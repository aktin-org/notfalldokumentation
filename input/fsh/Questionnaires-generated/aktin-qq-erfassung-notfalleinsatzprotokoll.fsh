// ART-DECOR notap-: Questionnaire 2.16.840.1.113883.2.6.60.9.24.1, Stand 2026-11-02T17:03:06, abgeleitet aus Transaktion 2.16.840.1.113883.2.6.60.9.4.13
// Abweichungen vom ART-DECOR-Export, siehe Kommentare an den Items:
//  - Felder mit Sonderwerten (Zahl oder Zeichenkette plus Sonderwert, z. B. -1 = nicht gemessen): Typ bleibt, kein answerValueSet
//    (R4: nur bei choice/open-choice zulaessig), keine Wertgrenzen, Sonderwerte als Hilfetext (itemControl help). Das FML-Mapping loest sie auf.
//  - der Verweis auf das Sonderwert-ValueSet steht als Kommentar am Item
//  - Einheiten (questionnaire-unitOption) und Wertgrenzen fuer quantity aus dem Datensatz ergaenzt
Alias: $aktin-cs-feldnamen = http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen
Alias: $ucum = http://unitsofmeasure.org

Instance: aktin-qq-erfassung-notfalleinsatzprotokoll
InstanceOf: Questionnaire
Usage: #definition
Title: "Erfassung Notfalleinsatzprotokoll 7.1"
Description: "Erfassung aller 262 Datenelemente des Gesamtdatensatzes durch das Einsatzteam. Pflichtfelder laut Spezifikation haben die Mindestkardinalität 1, Mehrfachfelder die Höchstkardinalität *."
* url = "http://aktin.org/fhir/Questionnaire/aktin-qq-erfassung-notfalleinsatzprotokoll"
* language = #de-DE
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.16.840.1.113883.2.6.60.9.24.1"
* version = "2.0.0"
* name = "AKTIN_Erfassung_Notfalleinsatzprotokoll"
* title = "Erfassung Notfalleinsatzprotokoll (DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1)"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Erfassung aller 262 Datenelemente des Gesamtdatensatzes durch das Einsatzteam. Pflichtfelder laut Spezifikation haben die Mindestkardinalität 1, Mehrfachfelder die Höchstkardinalität *. Datensatz: DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Abgeleitet aus der ART-DECOR-Transaktion „Erfassung Notfalleinsatzprotokoll“ (2.16.840.1.113883.2.6.60.9.4.13)."
* copyright = "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI)."
* item[0]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "Strukturdaten"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten"
  * code = $aktin-cs-feldnamen#Strukturdaten "Strukturdaten"
  * text = "Strukturdaten"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Protokolltyp"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Protokolltyp"
    * code = $aktin-cs-feldnamen#Protokolltyp "Protokolltyp (NA/RD)"
    * text = "Protokolltyp (NA/RD)"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-protokolltyp"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-dokumentiert-nicht-bekannt. Sie werden als Zeichenkette erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Standortkennung"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Standortkennung"
    * code = $aktin-cs-feldnamen#Standortkennung "Standort Rettungsmittel (AGS)"
    * text = "Standort Rettungsmittel (AGS)"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Standortkennung-help"
      * text = "Sonderwerte: -1 = nicht dokumentiert; 99999999 = nicht bekannt"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ProjektID"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.ProjektID"
    * code = $aktin-cs-feldnamen#ProjektID "Projekt-ID"
    * text = "Projekt-ID"
    * type = #string
    * required = true
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Leitstelle"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Leitstelle"
    * code = $aktin-cs-feldnamen#Leitstelle "Heimatleitstelle"
    * text = "Heimatleitstelle"
    * type = #string
    * required = true
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Softwarekennung"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Softwarekennung"
    * code = $aktin-cs-feldnamen#Softwarekennung "Dokumentationssoftware und Version"
    * text = "Dokumentationssoftware und Version"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "EinsatzNr"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.EinsatzNr"
    * code = $aktin-cs-feldnamen#EinsatzNr "Einsatznummer"
    * text = "Einsatznummer"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "PatNr"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.PatNr"
    * code = $aktin-cs-feldnamen#PatNr "Patientennummer"
    * text = "Patientennummer"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "AuftrNr"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.AuftrNr"
    * code = $aktin-cs-feldnamen#AuftrNr "Auftragsnummer"
    * text = "Auftragsnummer"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "RettungstechnischeDaten"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten"
  * code = $aktin-cs-feldnamen#RettungstechnischeDaten "Rettungstechnische Daten"
  * text = "Rettungstechnische Daten"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Primaerschluessel"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Primaerschluessel"
    * code = $aktin-cs-feldnamen#Primaerschluessel "Primärschlüssel (Auftragsnummer Leitstelle)"
    * text = "Primärschlüssel (Auftragsnummer Leitstelle)"
    * type = #string
    * required = true
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "EinsatzArt"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzArt"
    * code = $aktin-cs-feldnamen#EinsatzArt "Einsatzart"
    * text = "Einsatzart"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-einsatzart"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-amtlicher-gemeindeschluessel-des-einsatzortes. Sie werden als Zeichenkette erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Gemeindeschluessel"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Gemeindeschluessel"
    * code = $aktin-cs-feldnamen#Gemeindeschluessel "Gemeindeschlüssel Einsatzort"
    * text = "Gemeindeschlüssel Einsatzort"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Gemeindeschluessel-help"
      * text = "Sonderwerte: -1 = nicht dokumentiert; 99999998 = Einsatzort im Ausland; 99999999 = nicht bekannt"
      * type = #display
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-dokumentiert-nicht-bekannt-2. Sie werden als Zeichenkette erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Postleitzahl"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Postleitzahl"
    * code = $aktin-cs-feldnamen#Postleitzahl "Postleitzahl Einsatzort"
    * text = "Postleitzahl Einsatzort"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Postleitzahl-help"
      * text = "Sonderwerte: -1 = nicht dokumentiert; 99999 = nicht bekannt"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GeoEinsatzort"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.GeoEinsatzort"
    * code = $aktin-cs-feldnamen#GeoEinsatzort "Geokoordinaten Einsatzort"
    * text = "Geokoordinaten Einsatzort"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "EinsatzortTyp"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzortTyp"
    * code = $aktin-cs-feldnamen#EinsatzortTyp "Art des Einsatzortes"
    * text = "Art des Einsatzortes"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-beschreibung-des-einsatzortes"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "RDTransport"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.RDTransport"
    * code = $aktin-cs-feldnamen#RDTransport "Transportierendes Rettungsmittel"
    * text = "Transportierendes Rettungsmittel"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-rettungsdienstlicher-transport"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "AerztlBegleit"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AerztlBegleit"
    * code = $aktin-cs-feldnamen#AerztlBegleit "Ärztliche Transportbegleitung"
    * text = "Ärztliche Transportbegleitung"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-aerztliche-transportbegleitung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "NotarztNachgefordert"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.NotarztNachgefordert"
    * code = $aktin-cs-feldnamen#NotarztNachgefordert "Notarzt nachgefordert"
    * text = "Notarzt nachgefordert"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "TNANachgefordert"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.TNANachgefordert"
    * code = $aktin-cs-feldnamen#TNANachgefordert "Telenotarzt nachgefordert"
    * text = "Telenotarzt nachgefordert"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "KeinTranspMitPat"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.KeinTranspMitPat"
    * code = $aktin-cs-feldnamen#KeinTranspMitPat "Kein Transport trotz Patientenkontakt"
    * text = "Kein Transport trotz Patientenkontakt"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-grund-fuer-einsatz-ohne-transport-trotz-patiente"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "KeinTranspOhnePat"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.KeinTranspOhnePat"
    * code = $aktin-cs-feldnamen#KeinTranspOhnePat "Kein Transport ohne Patientenkontakt"
    * text = "Kein Transport ohne Patientenkontakt"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-grund-fuer-einsatz-ohne-transport-da-kein-patien"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DokRM"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.DokRM"
    * code = $aktin-cs-feldnamen#DokRM "Dokumentierendes Rettungsmittel"
    * text = "Dokumentierendes Rettungsmittel"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-typ-des-dokumentierenden-rettungsmittels"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "BeteilRM"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.BeteilRM"
    * code = $aktin-cs-feldnamen#BeteilRM "Beteiligte Rettungsmittel"
    * text = "Beteiligte Rettungsmittel"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-typen-der-am-einsatz-beteiligten-rettungsmittel"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "AerztlQualifikation"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AerztlQualifikation"
    * code = $aktin-cs-feldnamen#AerztlQualifikation "Ärztliche Qualifikation"
    * text = "Ärztliche Qualifikation"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-notaerztl-transportaerztl-fachgebiet-qualifikati"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "StatusPersonal"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.StatusPersonal"
    * code = $aktin-cs-feldnamen#StatusPersonal "Qualifikation Personal"
    * text = "Qualifikation Personal"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-status-des-personals"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "EinsatzOrtName"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzOrtName"
    * code = $aktin-cs-feldnamen#EinsatzOrtName "Einsatzort (Ort)"
    * text = "Einsatzort (Ort)"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 50
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "EinsatzStrasseName"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzStrasseName"
    * code = $aktin-cs-feldnamen#EinsatzStrasseName "Einsatzort (Straße)"
    * text = "Einsatzort (Straße)"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 100
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "KollapsBeobachtet"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.KollapsBeobachtet"
    * code = $aktin-cs-feldnamen#KollapsBeobachtet "Kollaps beobachtet"
    * text = "Kollaps beobachtet"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "AnkunftVorRettungsdienst"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AnkunftVorRettungsdienst"
    * code = $aktin-cs-feldnamen#AnkunftVorRettungsdienst "Notarzt vor Rettungsdienst eingetroffen"
    * text = "Notarzt vor Rettungsdienst eingetroffen"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "NotarztName"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.NotarztName"
    * code = $aktin-cs-feldnamen#NotarztName "Name Notärztin oder Notarzt"
    * text = "Name Notärztin oder Notarzt"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 100
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "AssistenzName"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AssistenzName"
    * code = $aktin-cs-feldnamen#AssistenzName "Name Assistenz"
    * text = "Name Assistenz"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 100
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "TeamName"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.TeamName"
    * code = $aktin-cs-feldnamen#TeamName "Weitere Teammitglieder"
    * text = "Weitere Teammitglieder"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
    * maxLength = 100
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "RufnameFahrzeug"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.RufnameFahrzeug"
    * code = $aktin-cs-feldnamen#RufnameFahrzeug "Funkrufname Fahrzeug"
    * text = "Funkrufname Fahrzeug"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
    * maxLength = 50
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "FehleinsatzGrund"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.FehleinsatzGrund"
    * code = $aktin-cs-feldnamen#FehleinsatzGrund "Grund Fehleinsatz"
    * text = "Grund Fehleinsatz"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-fehleinsatz"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Dokumentierend"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Dokumentierend"
    * code = $aktin-cs-feldnamen#Dokumentierend "Dokumentierende Person"
    * text = "Dokumentierende Person"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 100
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "ZeitenEinsatzablauf"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf"
  * code = $aktin-cs-feldnamen#ZeitenEinsatzablauf "Zeiten Einsatzablauf"
  * text = "Zeiten Einsatzablauf"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Einsatzdatum"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.Einsatzdatum"
    * code = $aktin-cs-feldnamen#Einsatzdatum "Einsatzdatum"
    * text = "Einsatzdatum"
    * type = #date
    * required = true
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "SymptombeginnVor24h"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.SymptombeginnVor24h"
    * code = $aktin-cs-feldnamen#SymptombeginnVor24h "Symptombeginn länger als 24 h"
    * text = "Symptombeginn länger als 24 h"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-unbekannt-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Symptombeginn"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.Symptombeginn"
    * code = $aktin-cs-feldnamen#Symptombeginn "Zeitpunkt Symptombeginn"
    * text = "Zeitpunkt Symptombeginn"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "SymptombeginnGesichert"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.SymptombeginnGesichert"
    * code = $aktin-cs-feldnamen#SymptombeginnGesichert "Symptombeginn gesichert oder geschätzt"
    * text = "Symptombeginn gesichert oder geschätzt"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ist-der-symptombeginn-gesichert-oder-geschaetzt"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZeitNotfallmeldung"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitNotfallmeldung"
    * code = $aktin-cs-feldnamen#ZeitNotfallmeldung "Eingang Notruf"
    * text = "Eingang Notruf"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZeitAlarm"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAlarm"
    * code = $aktin-cs-feldnamen#ZeitAlarm "Alarmierung"
    * text = "Alarmierung"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZeitAusruecken"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAusruecken"
    * code = $aktin-cs-feldnamen#ZeitAusruecken "Ausrücken (Status 3)"
    * text = "Ausrücken (Status 3)"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZeitAnkunftEinsatzort"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAnkunftEinsatzort"
    * code = $aktin-cs-feldnamen#ZeitAnkunftEinsatzort "Ankunft Einsatzort (Status 4)"
    * text = "Ankunft Einsatzort (Status 4)"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZeitAnkunftPatientPatientenkontakt"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAnkunftPatientPatientenkontakt"
    * code = $aktin-cs-feldnamen#ZeitAnkunftPatientPatientenkontakt "Ankunft beim Patienten"
    * text = "Ankunft beim Patienten"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZeitTransportbeginn"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitTransportbeginn"
    * code = $aktin-cs-feldnamen#ZeitTransportbeginn "Transportbeginn (Status 7)"
    * text = "Transportbeginn (Status 7)"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZeitEintreffenTransportziel"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitEintreffenTransportziel"
    * code = $aktin-cs-feldnamen#ZeitEintreffenTransportziel "Ankunft Transportziel (Status 8)"
    * text = "Ankunft Transportziel (Status 8)"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZeitUebergabePatient"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitUebergabePatient"
    * code = $aktin-cs-feldnamen#ZeitUebergabePatient "Patientenübergabe"
    * text = "Patientenübergabe"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZeitEinsatzende"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitEinsatzende"
    * code = $aktin-cs-feldnamen#ZeitEinsatzende "Einsatzende"
    * text = "Einsatzende"
    * type = #dateTime
    * required = true
    * repeats = false
    * readOnly = false
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "Patientendaten"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten"
  * code = $aktin-cs-feldnamen#Patientendaten "Patientendaten"
  * text = "Patientendaten"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"a"
    * extension[+]
      * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-minQuantity"
      * valueQuantity = 0 'a'
    * extension[+]
      * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-maxQuantity"
      * valueQuantity = 125 'a'
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Alter"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Alter"
    * code = $aktin-cs-feldnamen#Alter "Alter"
    * text = "Alter"
    * type = #quantity
    * required = true
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ValiditaetAlter"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.ValiditaetAlter"
    * code = $aktin-cs-feldnamen#ValiditaetAlter "Alter gesichert oder geschätzt"
    * text = "Alter gesichert oder geschätzt"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-gesichert-geschaetzt"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Geschlecht"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Geschlecht"
    * code = $aktin-cs-feldnamen#Geschlecht "Geschlecht"
    * text = "Geschlecht"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-geschlecht-des-patienten"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "PatName"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatName"
    * code = $aktin-cs-feldnamen#PatName "Nachname"
    * text = "Nachname"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 50
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "PatPseudonym"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatPseudonym"
    * code = $aktin-cs-feldnamen#PatPseudonym "Pseudonym verwendet"
    * text = "Pseudonym verwendet"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "PatVorname"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatVorname"
    * code = $aktin-cs-feldnamen#PatVorname "Vorname"
    * text = "Vorname"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 50
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "PatGebDat"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatGebDat"
    * code = $aktin-cs-feldnamen#PatGebDat "Geburtsdatum"
    * text = "Geburtsdatum"
    * type = #date
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GebDatGeschaetzt"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.GebDatGeschaetzt"
    * code = $aktin-cs-feldnamen#GebDatGeschaetzt "Geburtsdatum geschätzt"
    * text = "Geburtsdatum geschätzt"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Strasse"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Strasse"
    * code = $aktin-cs-feldnamen#Strasse "Wohnadresse Straße"
    * text = "Wohnadresse Straße"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 100
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Plz"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Plz"
    * code = $aktin-cs-feldnamen#Plz "Wohnadresse Postleitzahl"
    * text = "Wohnadresse Postleitzahl"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 10
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Ort"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Ort"
    * code = $aktin-cs-feldnamen#Ort "Wohnadresse Ort"
    * text = "Wohnadresse Ort"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 50
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Kasse"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Kasse"
    * code = $aktin-cs-feldnamen#Kasse "Krankenkasse"
    * text = "Krankenkasse"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 50
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "KasseNr"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.KasseNr"
    * code = $aktin-cs-feldnamen#KasseNr "Kassennummer"
    * text = "Kassennummer"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "VersNr"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.VersNr"
    * code = $aktin-cs-feldnamen#VersNr "Versichertennummer"
    * text = "Versichertennummer"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Notfallgeschehen"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Notfallgeschehen"
    * code = $aktin-cs-feldnamen#Notfallgeschehen "Notfallgeschehen und Anamnese"
    * text = "Notfallgeschehen und Anamnese"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 2000
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "BMIunter40"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.BMIunter40"
    * code = $aktin-cs-feldnamen#BMIunter40 "BMI unter 40"
    * text = "BMI unter 40"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Versorgungssituation"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Versorgungssituation"
    * code = $aktin-cs-feldnamen#Versorgungssituation "Versorgungssituation vor dem Notfall"
    * text = "Versorgungssituation vor dem Notfall"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-versorgungssituation"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "AntikoagulanzienVorEreignis"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.AntikoagulanzienVorEreignis"
    * code = $aktin-cs-feldnamen#AntikoagulanzienVorEreignis "Antikoagulation vor dem Notfall"
    * text = "Antikoagulation vor dem Notfall"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-antikoagulanzien-vor-dem-notfallereignis"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Ersthelfermassnahmen"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Ersthelfermassnahmen"
    * code = $aktin-cs-feldnamen#Ersthelfermassnahmen "Ersthelfermaßnahmen"
    * text = "Ersthelfermaßnahmen"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ersthelfermassnahmen"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Dialysepflichtigkeit"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Dialysepflichtigkeit"
    * code = $aktin-cs-feldnamen#Dialysepflichtigkeit "Dialysepflicht"
    * text = "Dialysepflicht"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Infektiositaet"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Infektiositaet"
    * code = $aktin-cs-feldnamen#Infektiositaet "Bekannte Infektiosität"
    * text = "Bekannte Infektiosität"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "VitalProblem"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.VitalProblem"
    * code = $aktin-cs-feldnamen#VitalProblem "Vitale Probleme (cABCDE)"
    * text = "Vitale Probleme (cABCDE)"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-vitale-probleme-nach-abcde"
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "ErsteMesswerteUndBefunde"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde"
  * code = $aktin-cs-feldnamen#ErsteMesswerteUndBefunde "Erste Messwerte und Befunde"
  * text = "Erste Messwerte und Befunde"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Bewusstsein1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Bewusstsein1"
    * code = $aktin-cs-feldnamen#Bewusstsein1 "Bewusstseinslage"
    * text = "Bewusstseinslage"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-bewusstseinslage"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-untersucht-nicht-beurteilbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GlasgowComaScale1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GlasgowComaScale1"
    * code = $aktin-cs-feldnamen#GlasgowComaScale1 "GCS"
    * text = "GCS"
    * type = #integer
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "GlasgowComaScale1-help"
      * text = "Sonderwerte: -1 = nicht untersucht; 99 = nicht beurteilbar"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "NeurologischeAuffaelligkeiten1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.NeurologischeAuffaelligkeiten1"
    * code = $aktin-cs-feldnamen#NeurologischeAuffaelligkeiten1 "Neurologische Auffälligkeiten"
    * text = "Neurologische Auffälligkeiten"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-messbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mm[Hg]"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "SystolischerBlutdruck1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.SystolischerBlutdruck1"
    * code = $aktin-cs-feldnamen#SystolischerBlutdruck1 "Blutdruck systolisch"
    * text = "Blutdruck systolisch"
    * type = #quantity
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "SystolischerBlutdruck1-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "EKGBefund1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.EKGBefund1"
    * code = $aktin-cs-feldnamen#EKGBefund1 "EKG-Befund"
    * text = "EKG-Befund"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ekg-befund"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-beurteilbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"/min"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Herzfrequenz1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Herzfrequenz1"
    * code = $aktin-cs-feldnamen#Herzfrequenz1 "Herzfrequenz"
    * text = "Herzfrequenz"
    * type = #quantity
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Herzfrequenz1-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 999 = nicht beurteilbar"
      * type = #display
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-beurteilbar-2. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"/min"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Atemfrequenz1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Atemfrequenz1"
    * code = $aktin-cs-feldnamen#Atemfrequenz1 "Atemfrequenz"
    * text = "Atemfrequenz"
    * type = #quantity
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Atemfrequenz1-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 99 = nicht beurteilbar"
      * type = #display
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-messbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"%"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Sauerstoffsaettigung1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Sauerstoffsaettigung1"
    * code = $aktin-cs-feldnamen#Sauerstoffsaettigung1 "Sauerstoffsättigung (SpO₂)"
    * text = "Sauerstoffsättigung (SpO₂)"
    * type = #quantity
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Sauerstoffsaettigung1-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar"
      * type = #display
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-groesser-10-sekunden. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"s"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Rekapillarisierungszeit"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Rekapillarisierungszeit"
    * code = $aktin-cs-feldnamen#Rekapillarisierungszeit "Rekapillarisierungszeit"
    * text = "Rekapillarisierungszeit"
    * type = #quantity
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Rekapillarisierungszeit-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 11 = größer 10 Sekunden"
      * type = #display
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-beurteilbar-2. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Schmerzempfinden1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Schmerzempfinden1"
    * code = $aktin-cs-feldnamen#Schmerzempfinden1 "Schmerz (NRS)"
    * text = "Schmerz (NRS)"
    * type = #integer
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Schmerzempfinden1-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 99 = nicht beurteilbar"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Schmerzerleben"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Schmerzerleben"
    * code = $aktin-cs-feldnamen#Schmerzerleben "Schmerz tolerabel"
    * text = "Schmerz tolerabel"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-tolerabel-nicht-tolerabel"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-blutzucker. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mg/dL"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mmol/L"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxDecimalPlaces"
      * valueInteger = 1
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Blutzuckerwert1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Blutzuckerwert1"
    * code = $aktin-cs-feldnamen#Blutzuckerwert1 "Blutzucker"
    * text = "Blutzucker"
    * type = #quantity
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Blutzuckerwert1-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 997 = low; 998 = high; 999 = nicht messbar"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "BlutzuckerEinheit"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.BlutzuckerEinheit"
    * code = $aktin-cs-feldnamen#BlutzuckerEinheit "Einheit Blutzucker"
    * text = "Einheit Blutzucker"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-mg-dl-mmol-l"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-messbar-2. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"Cel"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxDecimalPlaces"
      * valueInteger = 1
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Temperatur"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Temperatur"
    * code = $aktin-cs-feldnamen#Temperatur "Körpertemperatur"
    * text = "Körpertemperatur"
    * type = #quantity
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Temperatur-help"
      * text = "Sonderwerte: -1.0 = nicht gemessen; 99.9 = nicht messbar"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Atmung1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Atmung1"
    * code = $aktin-cs-feldnamen#Atmung1 "Atmung (klinisch)"
    * text = "Atmung (klinisch)"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-klinische-befunde-atmung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Hautbefunde"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Hautbefunde"
    * code = $aktin-cs-feldnamen#Hautbefunde "Hautbefund"
    * text = "Hautbefund"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-hautbefunde"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Psyche1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Psyche1"
    * code = $aktin-cs-feldnamen#Psyche1 "Psychischer Zustand"
    * text = "Psychischer Zustand"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-psychischer-zustand"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Pupillenweite1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Pupillenweite1"
    * code = $aktin-cs-feldnamen#Pupillenweite1 "Pupillenweite"
    * text = "Pupillenweite"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-prae-pupillenweite"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Lichtreaktion1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Lichtreaktion1"
    * code = $aktin-cs-feldnamen#Lichtreaktion1 "Lichtreaktion"
    * text = "Lichtreaktion"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-messbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mm[Hg]"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "EtCO2Wert1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.EtCO2Wert1"
    * code = $aktin-cs-feldnamen#EtCO2Wert1 "etCO₂ unter Beatmung"
    * text = "etCO₂ unter Beatmung"
    * type = #quantity
    * required = false
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "EtCO2Wert1-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZeitErsteWerte"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ZeitErsteWerte"
    * code = $aktin-cs-feldnamen#ZeitErsteWerte "Zeitpunkt Erstbefund"
    * text = "Zeitpunkt Erstbefund"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GCSAugenOeffnen1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSAugenOeffnen1"
    * code = $aktin-cs-feldnamen#GCSAugenOeffnen1 "GCS Augenöffnen"
    * text = "GCS Augenöffnen"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-augen-oeffnen"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GCSVerbaleReaktion1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSVerbaleReaktion1"
    * code = $aktin-cs-feldnamen#GCSVerbaleReaktion1 "GCS verbale Reaktion"
    * text = "GCS verbale Reaktion"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-beste-verbale-reaktion"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GCSMotorischArmRechts1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischArmRechts1"
    * code = $aktin-cs-feldnamen#GCSMotorischArmRechts1 "GCS Motorik Arm rechts"
    * text = "GCS Motorik Arm rechts"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-beste-motorische-reaktion"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GCSMotorischArmLinks1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischArmLinks1"
    * code = $aktin-cs-feldnamen#GCSMotorischArmLinks1 "GCS Motorik Arm links"
    * text = "GCS Motorik Arm links"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-beste-motorische-reaktion"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GCSMotorischBeinRechts1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischBeinRechts1"
    * code = $aktin-cs-feldnamen#GCSMotorischBeinRechts1 "GCS Motorik Bein rechts"
    * text = "GCS Motorik Bein rechts"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-beste-motorische-reaktion"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GCSMotorischBeinLinks1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischBeinLinks1"
    * code = $aktin-cs-feldnamen#GCSMotorischBeinLinks1 "GCS Motorik Bein links"
    * text = "GCS Motorik Bein links"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-beste-motorische-reaktion"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "NeurologischeAuffaelligkeitenSonstige1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.NeurologischeAuffaelligkeitenSonstige1"
    * code = $aktin-cs-feldnamen#NeurologischeAuffaelligkeitenSonstige1 "Sonstige neurologische Auffälligkeiten"
    * text = "Sonstige neurologische Auffälligkeiten"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ExtremitaetenbewegungArmRechts1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungArmRechts1"
    * code = $aktin-cs-feldnamen#ExtremitaetenbewegungArmRechts1 "Kraft Arm rechts"
    * text = "Kraft Arm rechts"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ExtremitaetenbewegungArmLinks1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungArmLinks1"
    * code = $aktin-cs-feldnamen#ExtremitaetenbewegungArmLinks1 "Kraft Arm links"
    * text = "Kraft Arm links"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ExtremitaetenbewegungBeinRechts1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungBeinRechts1"
    * code = $aktin-cs-feldnamen#ExtremitaetenbewegungBeinRechts1 "Kraft Bein rechts"
    * text = "Kraft Bein rechts"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ExtremitaetenbewegungBeinLinks1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungBeinLinks1"
    * code = $aktin-cs-feldnamen#ExtremitaetenbewegungBeinLinks1 "Kraft Bein links"
    * text = "Kraft Bein links"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "PupillenweiteRechts1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.PupillenweiteRechts1"
    * code = $aktin-cs-feldnamen#PupillenweiteRechts1 "Pupillenweite rechts"
    * text = "Pupillenweite rechts"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenweite-rechts"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "PupillenweiteLinks1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.PupillenweiteLinks1"
    * code = $aktin-cs-feldnamen#PupillenweiteLinks1 "Pupillenweite links"
    * text = "Pupillenweite links"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenweite-rechts"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "LichtreaktionRechts1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.LichtreaktionRechts1"
    * code = $aktin-cs-feldnamen#LichtreaktionRechts1 "Lichtreaktion rechts"
    * text = "Lichtreaktion rechts"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion-rechts"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "LichtreaktionLinks1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.LichtreaktionLinks1"
    * code = $aktin-cs-feldnamen#LichtreaktionLinks1 "Lichtreaktion links"
    * text = "Lichtreaktion links"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion-rechts"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-messbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mm[Hg]"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DiastolischerBlutdruck1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.DiastolischerBlutdruck1"
    * code = $aktin-cs-feldnamen#DiastolischerBlutdruck1 "Blutdruck diastolisch"
    * text = "Blutdruck diastolisch"
    * type = #quantity
    * required = false
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "DiastolischerBlutdruck1-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "SauerstoffsaettigungRaumluft1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.SauerstoffsaettigungRaumluft1"
    * code = $aktin-cs-feldnamen#SauerstoffsaettigungRaumluft1 "SpO₂ bei Raumluft gemessen"
    * text = "SpO₂ bei Raumluft gemessen"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "HerzfrequenzRhythmisch1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.HerzfrequenzRhythmisch1"
    * code = $aktin-cs-feldnamen#HerzfrequenzRhythmisch1 "Herzaktion rhythmisch"
    * text = "Herzaktion rhythmisch"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-errechenbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "qSOFA"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.qSOFA"
    * code = $aktin-cs-feldnamen#qSOFA "qSOFA-Score"
    * text = "qSOFA-Score"
    * type = #integer
    * required = false
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "qSOFA-help"
      * text = "Sonderwerte: 99 = nicht errechenbar"
      * type = #display
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-errechenbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "NEWS2Score"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.NEWS2Score"
    * code = $aktin-cs-feldnamen#NEWS2Score "NEWS2-Score"
    * text = "NEWS2-Score"
    * type = #integer
    * required = false
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "NEWS2Score-help"
      * text = "Sonderwerte: 99 = nicht errechenbar"
      * type = #display
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "ErstbefundeVerlegung"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung"
  * code = $aktin-cs-feldnamen#ErstbefundeVerlegung "Erstbefunde Verlegung"
  * text = "Erstbefunde Verlegung"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "VBeatmung"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.VBeatmung"
    * code = $aktin-cs-feldnamen#VBeatmung "Beatmung bei Verlegung"
    * text = "Beatmung bei Verlegung"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "VBeatmungDetail"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.VBeatmungDetail"
    * code = $aktin-cs-feldnamen#VBeatmungDetail "Differenzierte Beatmung (FiO₂ > 0,4)"
    * text = "Differenzierte Beatmung (FiO₂ > 0,4)"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "KatecholaminPflicht"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.KatecholaminPflicht"
    * code = $aktin-cs-feldnamen#KatecholaminPflicht "Katecholaminpflichtig"
    * text = "Katecholaminpflichtig"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "KatecholaminTherapie"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.KatecholaminTherapie"
    * code = $aktin-cs-feldnamen#KatecholaminTherapie "Mehr als ein Katecholamin"
    * text = "Mehr als ein Katecholamin"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "FortlaufendSedierung"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.FortlaufendSedierung"
    * code = $aktin-cs-feldnamen#FortlaufendSedierung "Laufende Sedierung oder Narkose"
    * text = "Laufende Sedierung oder Narkose"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "VigilanzMinderung"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.VigilanzMinderung"
    * code = $aktin-cs-feldnamen#VigilanzMinderung "Vigilanzminderung (GCS < 9)"
    * text = "Vigilanzminderung (GCS < 9)"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "InvasivBlutdruck"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.InvasivBlutdruck"
    * code = $aktin-cs-feldnamen#InvasivBlutdruck "Invasive Blutdruckmessung"
    * text = "Invasive Blutdruckmessung"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "SpezDevices"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.SpezDevices"
    * code = $aktin-cs-feldnamen#SpezDevices "Spezielle Devices"
    * text = "Spezielle Devices"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-spezielle-devices"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * valueInteger = 0
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * valueInteger = 9
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "AnzahlPerfusor"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.AnzahlPerfusor"
    * code = $aktin-cs-feldnamen#AnzahlPerfusor "Anzahl Perfusoren"
    * text = "Anzahl Perfusoren"
    * type = #integer
    * required = true
    * repeats = false
    * readOnly = false
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "EinschaetzungVerlegungsarzt"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt"
  * code = $aktin-cs-feldnamen#EinschaetzungVerlegungsarzt "Einschätzung ärztliche Verlegungsbegleitung"
  * text = "Einschätzung ärztliche Verlegungsbegleitung"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "IndikationArztbegleitung"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt.IndikationArztbegleitung"
    * code = $aktin-cs-feldnamen#IndikationArztbegleitung "Indikation Arztbegleitung"
    * text = "Indikation Arztbegleitung"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZDringlichkeit"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt.ZDringlichkeit"
    * code = $aktin-cs-feldnamen#ZDringlichkeit "Zeitliche Dringlichkeit"
    * text = "Zeitliche Dringlichkeit"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-zeitliche-dringlichkeit"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "IndikationIT"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt.IndikationIT"
    * code = $aktin-cs-feldnamen#IndikationIT "Indikation Intensivtransport"
    * text = "Indikation Intensivtransport"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-indikation-intensivtransport"
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "Diagnosen"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen"
  * code = $aktin-cs-feldnamen#Diagnosen "Diagnosen"
  * text = "Diagnosen"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Diagnose"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Diagnose"
    * code = $aktin-cs-feldnamen#Diagnose "Verdachtsdiagnosen"
    * text = "Verdachtsdiagnosen"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-verdachtsdiagnosen"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DiagnoseSonstige_ZNS"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeZNS"
    * code = $aktin-cs-feldnamen#DiagnoseSonstige_ZNS "Sonstige Diagnose ZNS"
    * text = "Sonstige Diagnose ZNS"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DiagnoseSonstige_HerzKreislauf"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeHerzKreislauf"
    * code = $aktin-cs-feldnamen#DiagnoseSonstige_HerzKreislauf "Sonstige Diagnose Herz-Kreislauf"
    * text = "Sonstige Diagnose Herz-Kreislauf"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DiagnoseSonstige_Atmung"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeAtmung"
    * code = $aktin-cs-feldnamen#DiagnoseSonstige_Atmung "Sonstige Diagnose Atmung"
    * text = "Sonstige Diagnose Atmung"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DiagnoseSonstige_Abdomen"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeAbdomen"
    * code = $aktin-cs-feldnamen#DiagnoseSonstige_Abdomen "Sonstige Diagnose Abdomen"
    * text = "Sonstige Diagnose Abdomen"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DiagnoseSonstige_Psychiatrie"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigePsychiatrie"
    * code = $aktin-cs-feldnamen#DiagnoseSonstige_Psychiatrie "Sonstige Diagnose Psychiatrie"
    * text = "Sonstige Diagnose Psychiatrie"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DiagnoseSonstige_Stoffwechsel"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeStoffwechsel"
    * code = $aktin-cs-feldnamen#DiagnoseSonstige_Stoffwechsel "Sonstige Diagnose Stoffwechsel"
    * text = "Sonstige Diagnose Stoffwechsel"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DiagnoseSonstige_Paediatrie"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigePaediatrie"
    * code = $aktin-cs-feldnamen#DiagnoseSonstige_Paediatrie "Sonstige Diagnose Pädiatrie"
    * text = "Sonstige Diagnose Pädiatrie"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DiagnoseSonstige_Gynaekologie"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeGynaekologie"
    * code = $aktin-cs-feldnamen#DiagnoseSonstige_Gynaekologie "Sonstige Diagnose Gynäkologie"
    * text = "Sonstige Diagnose Gynäkologie"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DiagnoseSonstige_Sonstige"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeSonstige"
    * code = $aktin-cs-feldnamen#DiagnoseSonstige_Sonstige "Sonstige Diagnose, übrige"
    * text = "Sonstige Diagnose, übrige"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Heimbeatmung"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Heimbeatmung"
    * code = $aktin-cs-feldnamen#Heimbeatmung "Heimbeatmung"
    * text = "Heimbeatmung"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Heimsauerstoff"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Heimsauerstoff"
    * code = $aktin-cs-feldnamen#Heimsauerstoff "Heimsauerstoff"
    * text = "Heimsauerstoff"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Erstdiagnosen"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Erstdiagnosen"
    * code = $aktin-cs-feldnamen#Erstdiagnosen "Erstdiagnosen (Freitext)"
    * text = "Erstdiagnosen (Freitext)"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 500
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "VerletzungenDetails"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails"
  * code = $aktin-cs-feldnamen#VerletzungenDetails "Verletzungen im Detail"
  * text = "Verletzungen im Detail"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Verletzungsmuster"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Verletzungsmuster"
    * code = $aktin-cs-feldnamen#Verletzungsmuster "Verletzungsmuster"
    * text = "Verletzungsmuster"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-verletzungsmuster"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Unfallursache"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallursache"
    * code = $aktin-cs-feldnamen#Unfallursache "Unfallursache"
    * text = "Unfallursache"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-unfallursache"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Unfallmechanismus"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallmechanismus"
    * code = $aktin-cs-feldnamen#Unfallmechanismus "Unfallmechanismus"
    * text = "Unfallmechanismus"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-unfallmechanismus"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Unfallhergang"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallhergang"
    * code = $aktin-cs-feldnamen#Unfallhergang "Unfallhergang"
    * text = "Unfallhergang"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-unfallhergang"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "HelmPat"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.HelmPat"
    * code = $aktin-cs-feldnamen#HelmPat "Helm getragen"
    * text = "Helm getragen"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-unbekannt-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Penetrierend"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Penetrierend"
    * code = $aktin-cs-feldnamen#Penetrierend "Penetrierende Verletzung"
    * text = "Penetrierende Verletzung"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-penetrierende-verletzung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Instabil"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Instabil"
    * code = $aktin-cs-feldnamen#Instabil "Instabile Verletzung"
    * text = "Instabile Verletzung"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-instabile-verletzung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "SensomotorDefizit"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.SensomotorDefizit"
    * code = $aktin-cs-feldnamen#SensomotorDefizit "Sensomotorisches Defizit"
    * text = "Sensomotorisches Defizit"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-sensomotorisches-defizit"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Amputation"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Amputation"
    * code = $aktin-cs-feldnamen#Amputation "Amputation"
    * text = "Amputation"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-amputation"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Unfallhergang2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallhergang2"
    * code = $aktin-cs-feldnamen#Unfallhergang2 "Unfallart (Zusatz)"
    * text = "Unfallart (Zusatz)"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-unfallart"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "VerletzungenSonstige"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.VerletzungenSonstige"
    * code = $aktin-cs-feldnamen#VerletzungenSonstige "Sonstige Verletzung"
    * text = "Sonstige Verletzung"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GewaltSonstige"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.GewaltSonstige"
    * code = $aktin-cs-feldnamen#GewaltSonstige "Sonstige Gewalteinwirkung"
    * text = "Sonstige Gewalteinwirkung"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "Scores"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Scores"
  * code = $aktin-cs-feldnamen#Scores "Scores"
  * text = "Scores"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "NACAScore"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Scores.NACAScore"
    * code = $aktin-cs-feldnamen#NACAScore "NACA-Score"
    * text = "NACA-Score"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-naca-score"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "MNACAScore"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Scores.MNACAScore"
    * code = $aktin-cs-feldnamen#MNACAScore "M-NACA-Score (berechnet)"
    * text = "M-NACA-Score (berechnet)"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-m-naca-score"
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "RDMassnahmen"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen"
  * code = $aktin-cs-feldnamen#RDMassnahmen "Rettungsdienstliche Maßnahmen"
  * text = "Rettungsdienstliche Maßnahmen"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Airway"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Airway"
    * code = $aktin-cs-feldnamen#Airway "Atemwegsmaßnahmen"
    * text = "Atemwegsmaßnahmen"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-airway-massnahmen"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Atemunterst"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Atemunterst"
    * code = $aktin-cs-feldnamen#Atemunterst "Atemunterstützung und Beatmung"
    * text = "Atemunterstützung und Beatmung"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-atemunterstuetzung-beatmung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "CirculationZugang"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.CirculationZugang"
    * code = $aktin-cs-feldnamen#CirculationZugang "Gefäßzugang"
    * text = "Gefäßzugang"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-medikamentenzugang"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "SpezMassn"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.SpezMassn"
    * code = $aktin-cs-feldnamen#SpezMassn "Spezielle Maßnahmen"
    * text = "Spezielle Maßnahmen"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-spezielle-massnahmen"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "EKG12Kanal"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.EKG12Kanal"
    * code = $aktin-cs-feldnamen#EKG12Kanal "12-Kanal-EKG"
    * text = "12-Kanal-EKG"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-12-kanal-ekg"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Medizintechnik"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Medizintechnik"
    * code = $aktin-cs-feldnamen#Medizintechnik "Medizintechnik"
    * text = "Medizintechnik"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-medizintechnik"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "LagTrans"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.LagTrans"
    * code = $aktin-cs-feldnamen#LagTrans "Lagerung und Rettungstechnik"
    * text = "Lagerung und Rettungstechnik"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-lagerungs-und-rettungstechnik"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DurchfHeilkundlMassn"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DurchfHeilkundlMassn"
    * code = $aktin-cs-feldnamen#DurchfHeilkundlMassn "Eigenverantwortliche heilkundliche Maßnahmen"
    * text = "Eigenverantwortliche heilkundliche Maßnahmen"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-eigenstaendig-oder-eigenverantwortlich-durchgefu"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Behandlungspfad"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Behandlungspfad"
    * code = $aktin-cs-feldnamen#Behandlungspfad "Behandlungspfad"
    * text = "Behandlungspfad"
    * type = #string
    * required = false
    * repeats = true
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Airway2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Airway2"
    * code = $aktin-cs-feldnamen#Airway2 "Atemwegsmaßnahmen (Detail)"
    * text = "Atemwegsmaßnahmen (Detail)"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-airway-massnahmen2"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mm"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxDecimalPlaces"
      * valueInteger = 1
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "EndotrachealGroesse"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.EndotrachealGroesse"
    * code = $aktin-cs-feldnamen#EndotrachealGroesse "Tubusgröße"
    * text = "Tubusgröße"
    * type = #quantity
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"L/min"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxDecimalPlaces"
      * valueInteger = 1
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "SauerstoffgabeLiterMin"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.SauerstoffgabeLiterMin"
    * code = $aktin-cs-feldnamen#SauerstoffgabeLiterMin "Sauerstoff (l/min)"
    * text = "Sauerstoff (l/min)"
    * type = #quantity
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * valueInteger = 0
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * valueInteger = 99
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "IntubationVersuchAnzahl"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.IntubationVersuchAnzahl"
    * code = $aktin-cs-feldnamen#IntubationVersuchAnzahl "Anzahl Intubationsversuche"
    * text = "Anzahl Intubationsversuche"
    * type = #integer
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "CirculationZugang2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.CirculationZugang2"
    * code = $aktin-cs-feldnamen#CirculationZugang2 "Vorhandene Zugänge"
    * text = "Vorhandene Zugänge"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-circulation-zugang2"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GefaesszugangEintrag"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag"
    * code = $aktin-cs-feldnamen#GefaesszugangEintrag "Einzelner Gefäßzugang"
    * text = "Einzelner Gefäßzugang"
    * type = #group
    * required = false
    * repeats = true
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
        * valueBoolean = false
      * linkId = "ZugangArt"
      * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangArt"
      * code = $aktin-cs-feldnamen#ZugangArt "Art Gefäßzugang"
      * text = "Art Gefäßzugang"
      * type = #choice
      * required = false
      * repeats = false
      * readOnly = false
      * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-zugang-art"
    * item[+]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
        * valueBoolean = false
      * linkId = "ZugangArtSonstige"
      * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangArtSonstige"
      * code = $aktin-cs-feldnamen#ZugangArtSonstige "Art Gefäßzugang, sonstige"
      * text = "Art Gefäßzugang, sonstige"
      * type = #string
      * required = false
      * repeats = false
      * readOnly = false
      * maxLength = 50
    * item[+]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
        * valueBoolean = false
      * linkId = "ZugangOrt"
      * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangOrt"
      * code = $aktin-cs-feldnamen#ZugangOrt "Ort Gefäßzugang"
      * text = "Ort Gefäßzugang"
      * type = #choice
      * required = false
      * repeats = false
      * readOnly = false
      * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-zugang-ort"
    * item[+]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
        * valueBoolean = false
      * linkId = "ZugangOrtSonstige"
      * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangOrtSonstige"
      * code = $aktin-cs-feldnamen#ZugangOrtSonstige "Ort Gefäßzugang, sonstiger"
      * text = "Ort Gefäßzugang, sonstiger"
      * type = #string
      * required = false
      * repeats = false
      * readOnly = false
      * maxLength = 50
    * item[+]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
        * valueBoolean = false
      * linkId = "ZugangSeite"
      * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangSeite"
      * code = $aktin-cs-feldnamen#ZugangSeite "Seite Gefäßzugang"
      * text = "Seite Gefäßzugang"
      * type = #choice
      * required = false
      * repeats = false
      * readOnly = false
      * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-zugang-seite"
    * item[+]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
        * valueBoolean = false
      * linkId = "ZugangGroesse"
      * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangGroesse"
      * code = $aktin-cs-feldnamen#ZugangGroesse "Größe Gefäßzugang"
      * text = "Größe Gefäßzugang"
      * type = #choice
      * required = false
      * repeats = false
      * readOnly = false
      * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-zugang-groesse"
    * item[+]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
        * valueBoolean = false
      * linkId = "ZugangGroesseSonstige"
      * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangGroesseSonstige"
      * code = $aktin-cs-feldnamen#ZugangGroesseSonstige "Größe Gefäßzugang, sonstige"
      * text = "Größe Gefäßzugang, sonstige"
      * type = #string
      * required = false
      * repeats = false
      * readOnly = false
      * maxLength = 50
    * item[+]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/minValue"
        * valueInteger = 0
      * extension[+]
        * url = "http://hl7.org/fhir/StructureDefinition/maxValue"
        * valueInteger = 99
      * extension[+]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
        * valueBoolean = false
      * linkId = "ZugangAnzahl"
      * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangAnzahl"
      * code = $aktin-cs-feldnamen#ZugangAnzahl "Anzahl Gefäßzugänge"
      * text = "Anzahl Gefäßzugänge"
      * type = #integer
      * required = false
      * repeats = false
      * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZugangErschwert"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.ZugangErschwert"
    * code = $aktin-cs-feldnamen#ZugangErschwert "Zugang erschwert"
    * text = "Zugang erschwert"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-zugang-erschwert"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Beatmung"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Beatmung"
    * code = $aktin-cs-feldnamen#Beatmung "Beatmungsform"
    * text = "Beatmungsform"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-beatmung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "BeatmungFiO2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungFiO2"
    * code = $aktin-cs-feldnamen#BeatmungFiO2 "FiO₂ maximal"
    * text = "FiO₂ maximal"
    * type = #decimal
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"/min"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "BeatmungAF"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungAF"
    * code = $aktin-cs-feldnamen#BeatmungAF "Beatmungsfrequenz maximal"
    * text = "Beatmungsfrequenz maximal"
    * type = #quantity
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"L/min"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "BeatmungAMV"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungAMV"
    * code = $aktin-cs-feldnamen#BeatmungAMV "Atemminutenvolumen maximal"
    * text = "Atemminutenvolumen maximal"
    * type = #quantity
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mbar"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "BeatmungPEEP"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungPEEP"
    * code = $aktin-cs-feldnamen#BeatmungPEEP "PEEP maximal"
    * text = "PEEP maximal"
    * type = #quantity
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mbar"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "BeatmungPmax"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungPmax"
    * code = $aktin-cs-feldnamen#BeatmungPmax "Spitzendruck maximal"
    * text = "Spitzendruck maximal"
    * type = #quantity
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DefiArtGeraet"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiArtGeraet"
    * code = $aktin-cs-feldnamen#DefiArtGeraet "Art des Defibrillators"
    * text = "Art des Defibrillators"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-defi-geraeteart"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DefiSchockZ1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiSchockZ1"
    * code = $aktin-cs-feldnamen#DefiSchockZ1 "Zeitpunkt erster Schock"
    * text = "Zeitpunkt erster Schock"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * valueInteger = 0
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * valueInteger = 99
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DefiSchockAnzahl"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiSchockAnzahl"
    * code = $aktin-cs-feldnamen#DefiSchockAnzahl "Anzahl Schocks"
    * text = "Anzahl Schocks"
    * type = #integer
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"J"
    * extension[+]
      * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-minQuantity"
      * valueQuantity = 10 'J'
    * extension[+]
      * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-maxQuantity"
      * valueQuantity = 500 'J'
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DefiSchockEnergie"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiSchockEnergie"
    * code = $aktin-cs-feldnamen#DefiSchockEnergie "Energie maximal"
    * text = "Energie maximal"
    * type = #quantity
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "MassnahmenWeitere"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenWeitere"
    * code = $aktin-cs-feldnamen#MassnahmenWeitere "Weitere Maßnahmen"
    * text = "Weitere Maßnahmen"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-weitere-massnahmen"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "MassnahmenLagerungSonstige"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenLagerungSonstige"
    * code = $aktin-cs-feldnamen#MassnahmenLagerungSonstige "Lagerung, sonstige"
    * text = "Lagerung, sonstige"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * valueInteger = 0
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * valueInteger = 99
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "MassnahmenSpritzenpumpenAnzahl"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenSpritzenpumpenAnzahl"
    * code = $aktin-cs-feldnamen#MassnahmenSpritzenpumpenAnzahl "Anzahl Spritzenpumpen"
    * text = "Anzahl Spritzenpumpen"
    * type = #integer
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "MassnahmenSonstige"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenSonstige"
    * code = $aktin-cs-feldnamen#MassnahmenSonstige "Sonstige Maßnahmen"
    * text = "Sonstige Maßnahmen"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DurchfHeilkundlMassnText"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DurchfHeilkundlMassnText"
    * code = $aktin-cs-feldnamen#DurchfHeilkundlMassnText "Heilkundliche Maßnahmen (Freitext)"
    * text = "Heilkundliche Maßnahmen (Freitext)"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "MedikamentoeseTherapie"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie"
  * code = $aktin-cs-feldnamen#MedikamentoeseTherapie "Medikamentöse Therapie"
  * text = "Medikamentöse Therapie"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "MedikamentengabeEintrag"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.MedikamentengabeEintrag"
    * code = $aktin-cs-feldnamen#MedikamentengabeEintrag "Einzelne Medikamentengabe"
    * text = "Einzelne Medikamentengabe"
    * type = #group
    * required = true
    * repeats = true
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
        * valueBoolean = false
      * linkId = "Medikamentengabe"
      * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.MedikamentengabeEintrag.Medikamentengabe"
      * code = $aktin-cs-feldnamen#Medikamentengabe "Medikamente"
      * text = "Medikamente"
      * type = #choice
      * required = true
      * repeats = false
      * readOnly = false
      * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-medikamente"
    * item[+]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
        * valueBoolean = false
      * linkId = "MedikamentengabeDosis"
      * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.MedikamentengabeEintrag.MedikamentengabeDosis"
      * code = $aktin-cs-feldnamen#MedikamentengabeDosis "Dosis"
      * text = "Dosis"
      * type = #string
      * required = false
      * repeats = false
      * readOnly = false
      * maxLength = 20
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "InfusionsgabeEintrag"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.InfusionsgabeEintrag"
    * code = $aktin-cs-feldnamen#InfusionsgabeEintrag "Einzelne Infusionsgabe"
    * text = "Einzelne Infusionsgabe"
    * type = #group
    * required = true
    * repeats = true
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
        * valueBoolean = false
      * linkId = "Infusionsgabe"
      * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.InfusionsgabeEintrag.Infusionsgabe"
      * code = $aktin-cs-feldnamen#Infusionsgabe "Infusionen"
      * text = "Infusionen"
      * type = #choice
      * required = true
      * repeats = false
      * readOnly = false
      * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-infusionen"
    * item[+]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
        * valueBoolean = false
      * linkId = "InfusionsgabeMenge"
      * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.InfusionsgabeEintrag.InfusionsgabeMenge"
      * code = $aktin-cs-feldnamen#InfusionsgabeMenge "Infusionsmenge"
      * text = "Infusionsmenge"
      * type = #string
      * required = false
      * repeats = false
      * readOnly = false
      * maxLength = 20
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Lysetherapie"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.Lysetherapie"
    * code = $aktin-cs-feldnamen#Lysetherapie "Lysetherapie"
    * text = "Lysetherapie"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ersthelfermassnahmen-2"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "LysetherapieBeginn"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.LysetherapieBeginn"
    * code = $aktin-cs-feldnamen#LysetherapieBeginn "Beginn Lysetherapie"
    * text = "Beginn Lysetherapie"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "AbschlussBefundeBT"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT"
  * code = $aktin-cs-feldnamen#AbschlussBefundeBT "Abschlussbefunde bei Transport"
  * text = "Abschlussbefunde bei Transport"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Bewusstsein2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Bewusstsein2"
    * code = $aktin-cs-feldnamen#Bewusstsein2 "Bewusstseinslage"
    * text = "Bewusstseinslage"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-bewusstseinslage"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-untersucht-nicht-beurteilbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GlasgowComaScale2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.GlasgowComaScale2"
    * code = $aktin-cs-feldnamen#GlasgowComaScale2 "GCS"
    * text = "GCS"
    * type = #integer
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "GlasgowComaScale2-help"
      * text = "Sonderwerte: -1 = nicht untersucht; 99 = nicht beurteilbar"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "NeurologischeAuffaelligkeiten2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.NeurologischeAuffaelligkeiten2"
    * code = $aktin-cs-feldnamen#NeurologischeAuffaelligkeiten2 "Neurologische Auffälligkeiten"
    * text = "Neurologische Auffälligkeiten"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns-2"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-messbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mm[Hg]"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "SystolischerBlutdruck2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.SystolischerBlutdruck2"
    * code = $aktin-cs-feldnamen#SystolischerBlutdruck2 "Blutdruck systolisch"
    * text = "Blutdruck systolisch"
    * type = #quantity
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "SystolischerBlutdruck2-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "EKGBefund2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.EKGBefund2"
    * code = $aktin-cs-feldnamen#EKGBefund2 "EKG-Befund"
    * text = "EKG-Befund"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ekg-befund"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-beurteilbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"/min"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Herzfrequenz2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Herzfrequenz2"
    * code = $aktin-cs-feldnamen#Herzfrequenz2 "Herzfrequenz"
    * text = "Herzfrequenz"
    * type = #quantity
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Herzfrequenz2-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 999 = nicht beurteilbar"
      * type = #display
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-beurteilbar-2. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"/min"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Atemfrequenz2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Atemfrequenz2"
    * code = $aktin-cs-feldnamen#Atemfrequenz2 "Atemfrequenz"
    * text = "Atemfrequenz"
    * type = #quantity
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Atemfrequenz2-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 99 = nicht beurteilbar"
      * type = #display
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-messbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"%"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Sauerstoffsaettigung2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Sauerstoffsaettigung2"
    * code = $aktin-cs-feldnamen#Sauerstoffsaettigung2 "Sauerstoffsättigung (SpO₂)"
    * text = "Sauerstoffsättigung (SpO₂)"
    * type = #quantity
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Sauerstoffsaettigung2-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar"
      * type = #display
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-beurteilbar-2. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Schmerzempfinden2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Schmerzempfinden2"
    * code = $aktin-cs-feldnamen#Schmerzempfinden2 "Schmerz (NRS)"
    * text = "Schmerz (NRS)"
    * type = #integer
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Schmerzempfinden2-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 99 = nicht beurteilbar"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Atmung2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Atmung2"
    * code = $aktin-cs-feldnamen#Atmung2 "Atmung (klinisch)"
    * text = "Atmung (klinisch)"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-klinische-befunde-atmung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Psyche2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Psyche2"
    * code = $aktin-cs-feldnamen#Psyche2 "Psychischer Zustand"
    * text = "Psychischer Zustand"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-psychischer-zustand"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Pupillenweite2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Pupillenweite2"
    * code = $aktin-cs-feldnamen#Pupillenweite2 "Pupillenweite"
    * text = "Pupillenweite"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-prae-pupillenweite"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Lichtreaktion2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Lichtreaktion2"
    * code = $aktin-cs-feldnamen#Lichtreaktion2 "Lichtreaktion"
    * text = "Lichtreaktion"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "SoSiTransport"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.SoSiTransport"
    * code = $aktin-cs-feldnamen#SoSiTransport "Sondersignal bei Transport"
    * text = "Sondersignal bei Transport"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "OrtPatUeberg"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.OrtPatUeberg"
    * code = $aktin-cs-feldnamen#OrtPatUeberg "Übergabeort"
    * text = "Übergabeort"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ort-patienten-uebergabe"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZeitWerte2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ZeitWerte2"
    * code = $aktin-cs-feldnamen#ZeitWerte2 "Zeitpunkt Abschlussbefund"
    * text = "Zeitpunkt Abschlussbefund"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "NeurologieVerlauf"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.NeurologieVerlauf"
    * code = $aktin-cs-feldnamen#NeurologieVerlauf "Neurologischer Verlauf"
    * text = "Neurologischer Verlauf"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-neurologie-verlauf"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * valueInteger = 3
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * valueInteger = 15
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "GCSWert2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.GCSWert2"
    * code = $aktin-cs-feldnamen#GCSWert2 "GCS-Summe"
    * text = "GCS-Summe"
    * type = #integer
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "NeurologischeAuffaelligkeitenSonstige2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.NeurologischeAuffaelligkeitenSonstige2"
    * code = $aktin-cs-feldnamen#NeurologischeAuffaelligkeitenSonstige2 "Sonstige neurologische Auffälligkeiten"
    * text = "Sonstige neurologische Auffälligkeiten"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ExtremitaetenbewegungArmRechts2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungArmRechts2"
    * code = $aktin-cs-feldnamen#ExtremitaetenbewegungArmRechts2 "Kraft Arm rechts"
    * text = "Kraft Arm rechts"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ExtremitaetenbewegungArmLinks2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungArmLinks2"
    * code = $aktin-cs-feldnamen#ExtremitaetenbewegungArmLinks2 "Kraft Arm links"
    * text = "Kraft Arm links"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ExtremitaetenbewegungBeinRechts2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungBeinRechts2"
    * code = $aktin-cs-feldnamen#ExtremitaetenbewegungBeinRechts2 "Kraft Bein rechts"
    * text = "Kraft Bein rechts"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ExtremitaetenbewegungBeinLinks2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungBeinLinks2"
    * code = $aktin-cs-feldnamen#ExtremitaetenbewegungBeinLinks2 "Kraft Bein links"
    * text = "Kraft Bein links"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "PupillenweiteRechts2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.PupillenweiteRechts2"
    * code = $aktin-cs-feldnamen#PupillenweiteRechts2 "Pupillenweite rechts"
    * text = "Pupillenweite rechts"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenweite-rechts"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "PupillenweiteLinks2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.PupillenweiteLinks2"
    * code = $aktin-cs-feldnamen#PupillenweiteLinks2 "Pupillenweite links"
    * text = "Pupillenweite links"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenweite-rechts"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "LichtreaktionRechts2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.LichtreaktionRechts2"
    * code = $aktin-cs-feldnamen#LichtreaktionRechts2 "Lichtreaktion rechts"
    * text = "Lichtreaktion rechts"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion-rechts"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "LichtreaktionLinks2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.LichtreaktionLinks2"
    * code = $aktin-cs-feldnamen#LichtreaktionLinks2 "Lichtreaktion links"
    * text = "Lichtreaktion links"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion-rechts"
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-messbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mm[Hg]"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "DiastolischerBlutdruck2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.DiastolischerBlutdruck2"
    * code = $aktin-cs-feldnamen#DiastolischerBlutdruck2 "Blutdruck diastolisch"
    * text = "Blutdruck diastolisch"
    * type = #quantity
    * required = false
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "DiastolischerBlutdruck2-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "SauerstoffsaettigungRaumluft2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.SauerstoffsaettigungRaumluft2"
    * code = $aktin-cs-feldnamen#SauerstoffsaettigungRaumluft2 "SpO₂ bei Raumluft gemessen"
    * text = "SpO₂ bei Raumluft gemessen"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "HerzfrequenzRhythmisch2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.HerzfrequenzRhythmisch2"
    * code = $aktin-cs-feldnamen#HerzfrequenzRhythmisch2 "Herzaktion rhythmisch"
    * text = "Herzaktion rhythmisch"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "OrtPatUebergSonstige"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.OrtPatUebergSonstige"
    * code = $aktin-cs-feldnamen#OrtPatUebergSonstige "Übergabeort, sonstiger"
    * text = "Übergabeort, sonstiger"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "UebergVerzoegert"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.UebergVerzoegert"
    * code = $aktin-cs-feldnamen#UebergVerzoegert "Übergabe verzögert"
    * text = "Übergabe verzögert"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "UebergName"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.UebergName"
    * code = $aktin-cs-feldnamen#UebergName "Übernehmende Person"
    * text = "Übernehmende Person"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 75
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Bemerkungen"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Bemerkungen"
    * code = $aktin-cs-feldnamen#Bemerkungen "Bemerkungen"
    * text = "Bemerkungen"
    * type = #text
    * required = false
    * repeats = false
    * readOnly = false
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "AbschlussBefundeBTAV"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBTAV"
  * code = $aktin-cs-feldnamen#AbschlussBefundeBTAV "Abschlussbefunde bei Transport und ambulanter Versorgung"
  * text = "Abschlussbefunde bei Transport und ambulanter Versorgung"
  * type = #group
  * required = false
  * repeats = false
  * readOnly = false
  * item[0]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-blutzucker. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mg/dL"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mmol/L"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxDecimalPlaces"
      * valueInteger = 1
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Blutzuckerwert2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBTAV.Blutzuckerwert2"
    * code = $aktin-cs-feldnamen#Blutzuckerwert2 "Blutzucker (letzter Wert)"
    * text = "Blutzucker (letzter Wert)"
    * type = #quantity
    * required = false
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "Blutzuckerwert2-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 997 = low; 998 = high; 999 = nicht messbar"
      * type = #display
  * item[+]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-nicht-gemessen-nicht-messbar. Sie werden als Zahl erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption"
      * valueCoding = $ucum#"mm[Hg]"
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "EtCO2Wert2"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBTAV.EtCO2Wert2"
    * code = $aktin-cs-feldnamen#EtCO2Wert2 "etCO₂ (letzter Wert)"
    * text = "etCO₂ (letzter Wert)"
    * type = #quantity
    * required = false
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "EtCO2Wert2-help"
      * text = "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar"
      * type = #display
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "Zielklinik"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik"
  * code = $aktin-cs-feldnamen#Zielklinik "Zielklinik"
  * text = "Zielklinik"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    // Sonderwerte laut Spezifikation: http://aktin.org/fhir/ValueSet/aktin-vs-kennung-der-zielklinik. Sie werden als Zeichenkette erfasst, das FML-Mapping loest sie auf.
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "NummerZK"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.NummerZK"
    * code = $aktin-cs-feldnamen#NummerZK "Kennung Zielklinik"
    * text = "Kennung Zielklinik"
    * type = #string
    * required = true
    * repeats = false
    * readOnly = false
    * item[0]
      * extension[0]
        * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
        * valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#help "Help-Button"
      * linkId = "NummerZK-help"
      * text = "Sonderwerte: 000009998 = sonstige Zielklinik; 000009999 = anderes Transportziel (z.B. Arztpraxis)"
      * type = #display
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "AnmeldungPatient"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.AnmeldungPatient"
    * code = $aktin-cs-feldnamen#AnmeldungPatient "Voranmeldung erfolgt"
    * text = "Voranmeldung erfolgt"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "AnmeldungWo"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.AnmeldungWo"
    * code = $aktin-cs-feldnamen#AnmeldungWo "Voranmeldung bei Ressource"
    * text = "Voranmeldung bei Ressource"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-anmeldung-wo"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "AnmeldungWoSonstige"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.AnmeldungWoSonstige"
    * code = $aktin-cs-feldnamen#AnmeldungWoSonstige "Voranmeldung, sonstige Ressource"
    * text = "Voranmeldung, sonstige Ressource"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Transportziel"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.Transportziel"
    * code = $aktin-cs-feldnamen#Transportziel "Transportziel (Freitext)"
    * text = "Transportziel (Freitext)"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "EinsatzBesonderheiten"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinsatzBesonderheiten"
  * code = $aktin-cs-feldnamen#EinsatzBesonderheiten "Einsatzbesonderheiten"
  * text = "Einsatzbesonderheiten"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Einsatzbesonderheiten"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinsatzBesonderheiten.Einsatzbesonderheiten"
    * code = $aktin-cs-feldnamen#Einsatzbesonderheiten "Einsatzbesonderheiten"
    * text = "Einsatzbesonderheiten"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-einsatzbesonderheiten"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "PreEmergencyStatus"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinsatzBesonderheiten.PreEmergencyStatus"
    * code = $aktin-cs-feldnamen#PreEmergencyStatus "Zustand vor dem Notfall"
    * text = "Zustand vor dem Notfall"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-zustand-vor-eintritt-des-notfalls"
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "Reanimation"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Reanimation"
  * code = $aktin-cs-feldnamen#Reanimation "Reanimation"
  * text = "Reanimation"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Reanimationssituation"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Reanimation.Reanimationssituation"
    * code = $aktin-cs-feldnamen#Reanimationssituation "Reanimationssituation"
    * text = "Reanimationssituation"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-lag-eine-reanimationssituation-vor-wurde-von-der"
* item[+]
  * extension[0]
    * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
    * valueBoolean = false
  * linkId = "ReanimationDetails"
  * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails"
  * code = $aktin-cs-feldnamen#ReanimationDetails "Reanimation im Detail"
  * text = "Reanimation im Detail"
  * type = #group
  * required = true
  * repeats = false
  * readOnly = false
  * item[0]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "Reanimationstechnik"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.Reanimationstechnik"
    * code = $aktin-cs-feldnamen#Reanimationstechnik "Reanimationstechnik"
    * text = "Reanimationstechnik"
    * type = #choice
    * required = true
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-reanimationstechnik"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "URKRSTST"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.URKRSTST"
    * code = $aktin-cs-feldnamen#URKRSTST "Vermutete Ursache Kreislaufstillstand"
    * text = "Vermutete Ursache Kreislaufstillstand"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-vermutete-ursache-des-kreislaufstillstandes"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "SPORT"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.SPORT"
    * code = $aktin-cs-feldnamen#SPORT "Zusammenhang mit Sport"
    * text = "Zusammenhang mit Sport"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZEOFR"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZEOFR"
    * code = $aktin-cs-feldnamen#ZEOFR "Eintreffen First Responder"
    * text = "Eintreffen First Responder"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZCKB"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZCKB"
    * code = $aktin-cs-feldnamen#ZCKB "Kollaps beobachtet durch"
    * text = "Kollaps beobachtet durch"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-kollaps-beobachtet-durch"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZCHDM"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZCHDM"
    * code = $aktin-cs-feldnamen#ZCHDM "Herzdruckmassage begonnen durch"
    * text = "Herzdruckmassage begonnen durch"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-beginn-der-herzdruckmassage-durch"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZCDEFI"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZCDEFI"
    * code = $aktin-cs-feldnamen#ZCDEFI "Erste Defibrillation durch"
    * text = "Erste Defibrillation durch"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-erste-defibrillation-durch"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZHDM"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZHDM"
    * code = $aktin-cs-feldnamen#ZHDM "Beginn Herzdruckmassage"
    * text = "Beginn Herzdruckmassage"
    * type = #dateTime
    * required = true
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZDEFI1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZDEFI1"
    * code = $aktin-cs-feldnamen#ZDEFI1 "Zeitpunkt erste Defibrillation"
    * text = "Zeitpunkt erste Defibrillation"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZROSC1"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZROSC1"
    * code = $aktin-cs-feldnamen#ZROSC1 "Zeitpunkt erster ROSC"
    * text = "Zeitpunkt erster ROSC"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ROSC"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ROSC"
    * code = $aktin-cs-feldnamen#ROSC "ROSC erreicht"
    * text = "ROSC erreicht"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-niemals-rosc-jemals-rosc"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "KHAUF"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.KHAUF"
    * code = $aktin-cs-feldnamen#KHAUF "Zustand bei Klinikaufnahme"
    * text = "Zustand bei Klinikaufnahme"
    * type = #choice
    * required = true
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-patientenzustand-bei-krankenhausaufnahme"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ZTOD"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZTOD"
    * code = $aktin-cs-feldnamen#ZTOD "Ende der Reanimationsmaßnahmen"
    * text = "Ende der Reanimationsmaßnahmen"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ReanimationJa"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationJa"
    * code = $aktin-cs-feldnamen#ReanimationJa "Reanimationsverlauf"
    * text = "Reanimationsverlauf"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-reanimation-ja"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ReanimationFeedback"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationFeedback"
    * code = $aktin-cs-feldnamen#ReanimationFeedback "Feedbacksystem eingesetzt"
    * text = "Feedbacksystem eingesetzt"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ReanimationTelefon"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationTelefon"
    * code = $aktin-cs-feldnamen#ReanimationTelefon "Telefonreanimation"
    * text = "Telefonreanimation"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ReanimationNein"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationNein"
    * code = $aktin-cs-feldnamen#ReanimationNein "Grund keine Reanimation"
    * text = "Grund keine Reanimation"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-reanimation-nein"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ReanimationNeinSonstige"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationNeinSonstige"
    * code = $aktin-cs-feldnamen#ReanimationNeinSonstige "Grund keine Reanimation, sonstiger"
    * text = "Grund keine Reanimation, sonstiger"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "UrsacheSonstige"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.UrsacheSonstige"
    * code = $aktin-cs-feldnamen#UrsacheSonstige "Ursache, sonstige"
    * text = "Ursache, sonstige"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "KollapsBeobachtetSonstige"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.KollapsBeobachtetSonstige"
    * code = $aktin-cs-feldnamen#KollapsBeobachtetSonstige "Kollaps beobachtet durch, sonstige"
    * text = "Kollaps beobachtet durch, sonstige"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "BeginnHDMSonstige"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.BeginnHDMSonstige"
    * code = $aktin-cs-feldnamen#BeginnHDMSonstige "Herzdruckmassage begonnen durch, sonstige"
    * text = "Herzdruckmassage begonnen durch, sonstige"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "ErsteDefiSonstige"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ErsteDefiSonstige"
    * code = $aktin-cs-feldnamen#ErsteDefiSonstige "Erste Defibrillation durch, sonstige"
    * text = "Erste Defibrillation durch, sonstige"
    * type = #string
    * required = false
    * repeats = false
    * readOnly = false
    * maxLength = 200
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "TodInfo"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.TodInfo"
    * code = $aktin-cs-feldnamen#TodInfo "Todesumstände"
    * text = "Todesumstände"
    * type = #choice
    * required = false
    * repeats = true
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-tod-info"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "TodArt"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.TodArt"
    * code = $aktin-cs-feldnamen#TodArt "Todesart"
    * text = "Todesart"
    * type = #choice
    * required = false
    * repeats = false
    * readOnly = false
    * answerValueSet = "http://aktin.org/fhir/ValueSet/aktin-vs-natuerlich-unklar-nicht-natuerlich"
  * item[+]
    * extension[0]
      * url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
      * valueBoolean = false
    * linkId = "TodZeit"
    * definition = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.TodZeit"
    * code = $aktin-cs-feldnamen#TodZeit "Todeszeitpunkt"
    * text = "Todeszeitpunkt"
    * type = #dateTime
    * required = false
    * repeats = false
    * readOnly = false
