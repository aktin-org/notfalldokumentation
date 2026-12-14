# Erfassung Notfalleinsatzprotokoll 7.1 - AKTIN Notfalldokumentation v2.0.0

## Logisches Modell: Erfassung Notfalleinsatzprotokoll 7.1 

**Usages:**

* This Logical Model is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-lm-erfassung-notfalleinsatzprotokoll.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

Diese Struktur ist abgeleitet von [Element](http://hl7.org/fhir/R4/datatypes.html#Element) 

#### Constraints

Diese Struktur ist abgeleitet von [Element](http://hl7.org/fhir/R4/datatypes.html#Element) 

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Element](http://hl7.org/fhir/R4/datatypes.html#Element) 

 **Snapshot-AnsichtView** 

#### Constraints

Diese Struktur ist abgeleitet von [Element](http://hl7.org/fhir/R4/datatypes.html#Element) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-lm-erfassung-notfalleinsatzprotokoll.csv), [Excel](../StructureDefinition-aktin-lm-erfassung-notfalleinsatzprotokoll.xlsx) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll",
  "version" : "2.0.0",
  "name" : "AKTIN_LM_Erfassung_Notfalleinsatzprotokoll",
  "title" : "Erfassung Notfalleinsatzprotokoll 7.1",
  "status" : "active",
  "date" : "2026-12-14",
  "publisher" : "AKTIN e.V.",
  "contact" : [{
    "name" : "AKTIN e.V.",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.aktin.org"
    }]
  },
  {
    "name" : "AKTIN e.V.",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.aktin.org/"
    }]
  }],
  "description" : "Szenario Präklinische Notfalldokumentation (ART-DECOR-Szenario DIVI-Notfalleinsatzprotokoll und MIND, Transaktionsgruppe 2.16.840.1.113883.2.6.60.9.4.12) mit der Transaktion **Erfassung Notfalleinsatzprotokoll** (2.16.840.1.113883.2.6.60.9.4.13) und allen 262 Datenelementen in 18 Gruppen und 3 Untergruppen aus dem Datensatz **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1** (2.16.840.1.113883.2.6.60.9.1.3), Version 7.1.2 (7.1 R2). Die Elementnamen sind die Feldnamen der Spezifikation. Felder mit Sonderwerten im Wertebereich behalten den Datentyp des Messwerts. Die Untergruppen Einzelne Medikamentengabe, Einzelne Infusionsgabe und Einzelner Gefäßzugang sind eine Ergänzung der Modellierung: Sie halten zusammengehörige Angaben zusammen, die in der Spezifikation getrennte Mehrfachfelder sind.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "logical",
  "abstract" : false,
  "type" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Element",
  "derivation" : "specialization",
  "differential" : {
    "element" : [{
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll",
      "short" : "Erfassung Notfalleinsatzprotokoll 7.1",
      "definition" : "Szenario Präklinische Notfalldokumentation (ART-DECOR-Szenario DIVI-Notfalleinsatzprotokoll und MIND, Transaktionsgruppe 2.16.840.1.113883.2.6.60.9.4.12) mit der Transaktion **Erfassung Notfalleinsatzprotokoll** (2.16.840.1.113883.2.6.60.9.4.13) und allen 262 Datenelementen in 18 Gruppen und 3 Untergruppen aus dem Datensatz **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1** (2.16.840.1.113883.2.6.60.9.1.3), Version 7.1.2 (7.1 R2). Die Elementnamen sind die Feldnamen der Spezifikation. Felder mit Sonderwerten im Wertebereich behalten den Datentyp des Messwerts. Die Untergruppen Einzelne Medikamentengabe, Einzelne Infusionsgabe und Einzelner Gefäßzugang sind eine Ergänzung der Modellierung: Sie halten zusammengehörige Angaben zusammen, die in der Spezifikation getrennte Mehrfachfelder sind."
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten",
      "short" : "Strukturdaten (5001)",
      "definition" : "Kapitel Strukturdaten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5001--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Protokolltyp",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Protokolltyp",
      "short" : "Protokolltyp (NA/RD) (5002)",
      "definition" : "Typ des verwendeten Protokolls: NA für Notarztdokumentation RD für Rettungsdienstdokumentation Sollte in Stammdaten fest dem Rettungsmittel/Personal zugewiesen werden. Beim Wechsel von Dokumentations-Pads zwischen Fahrzeugen muss unbedingt darauf geachtet werden, dass das korrekte Rettungsmittel mit der ihm zugeordneten Projekt-ID und der richtige Protokolltyp ausgewählt sind.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5002--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Standortkennung",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Standortkennung",
      "short" : "Standort Rettungsmittel (AGS) (5003)",
      "definition" : "Amtlicher Gemeindeschlüssel des RM-Standortes; BL-LK (Bundesland-Landkreis-Rettungswache;; Bundesland und Landkreis jeweils nach Vorgaben des Gemeindeschlüssels)\nAmtlicher Gemeindeschlüssel des Rettungsmittel-Standorts.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5003--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.ProjektID",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.ProjektID",
      "short" : "Projekt-ID (5004)",
      "definition" : "ProjektID\nStandortspezifische Nummer, die von einer zentralen Stelle vergeben und verwaltet wird. Standortverantwortliche sind aufgefordert, sich dort um eine ID-Zuteilung zu bemühen.\nEinmalig in Stammdaten einzupflegen.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5004--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Leitstelle",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Leitstelle",
      "short" : "Heimatleitstelle (5005)",
      "definition" : "Landkreiskennung der Heimatleitstelle (z.B. S für Stuttgart, OG für Offenburg)\nFür einen Standort immer konstant und sollte automatisiert beim Export zugeordnet werden.\nEinmalig in Stammdaten einzupflegen.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5005--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Softwarekennung",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Softwarekennung",
      "short" : "Dokumentationssoftware und Version (5006)",
      "definition" : "Kennung des Dokumentationssystems des Rettungsmittels und der Software-Version\nIdentifikation des Dokumentationssystems und der Software-Version, mit der die Einsatzdaten erzeugt wurden.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5006--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.EinsatzNr",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.EinsatzNr",
      "short" : "Einsatznummer (5007)",
      "definition" : "Text, je nach Zuordnung des Rettungsmittels zu Leitstelle/Standort bzw. nach Projekt festzulegen; Zeichenlimit: 50\nJe nach Bundesland / Rettungszweckverband festgelegtes eineindeutiges Kennzeichen des Einsatzes.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5007--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.PatNr",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.PatNr",
      "short" : "Patientennummer (5008)",
      "definition" : "Text, je nach Zuordnung des Rettungsmittels zu Leitstelle/Standort bzw. nach Projekt festzulegen; Zeichenlimit: 50\nJe nach Bundesland / Rettungszweckverband festgelegtes eineindeutiges Kennzeichen des Patienten.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5008--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.AuftrNr",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.AuftrNr",
      "short" : "Auftragsnummer (5009)",
      "definition" : "Text, je nach Zuordnung des Rettungsmittels zu Leitstelle/Standort bzw. nach Projekt festzulegen; Zeichenlimit: 50\nJe nach Bundesland / Rettungszweckverband festgelegtes eineindeutiges Kennzeichen des RD-Auftrages.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5009--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten",
      "short" : "Rettungstechnische Daten (5010)",
      "definition" : "Kapitel Rettungstechnische Daten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5010--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Primaerschluessel",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Primaerschluessel",
      "short" : "Primärschlüssel (Auftragsnummer Leitstelle) (5011)",
      "definition" : "eindeutiger Primärschlüssel für alle Fälle pro Jahr; Zeichenlimit 20\nInnerhalb eines Leitstellenbereiches darf in einem Kalenderjahr kein Primärschlüssel mehrfach vergeben werden.\nEs ist unbedingt darauf zu achten, dass im NA-Protokoll die NA-Auftragsnummer und im RD-Protokoll die RD- Auftragsnummer verwendet wird!\nBei mehreren Patienten in einem Einsatz, soll von der \"Heimatleitstelle\" für jeden Patienten eine separate Auftragsnummer zugeteilt werden. Diese ist ggf. anzufordern. Dort wo dies leitstellen-/abrechnungsseitig nicht möglich ist, soll der Primärschlüssel im jeweiligen Datensatz durch ein eindeutiges Suffix gekennzeichnet werden (bspw.\nAuftragsnummer der Leitstelle ergänzt mit -01 bis -99 oder mit -A bis -Z)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5011--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzArt",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzArt",
      "short" : "Einsatzart (5012)",
      "definition" : "Art des RD-Einsatzes/Notarzteinsatzes Für die Auswahl des zutreffenden Codes ist der Status zum Zeitpunkt der Alarmierung des dokumentierenden Rettungsmittels durch die Leitstelle maßgeblich.\n(d.h. in einem NA-Protokoll dürfen unter EinsatzArt nur Ausprägungen mit dem Inhalt \"mit (physisch anwesendem) NA\" dokumentiert werden, auch wenn der NA nachgefordert wurde und die primäre Alarmierung des RTW ohne NA erfolgte.\nIm RD-Protokoll dürfen - sofern bei Alarmierung des RTW (noch) keine Alarmierung eines NA/TNA erfolgt ist - unter EinsatzArt nur Ausprägungen mit dem Inhalt \"ohne NA\" dokumentiert werden, auch wenn es später zu einer NA- Nachforderung kam.)\nEinsatzarten \"mit (physisch anwesendem) NA\" (01, 03, 05, 07) bzw. \"mit...TNA\" (02, 03, 06, 07) sind immer dann auszuwählen, wenn bis zum Zeitpunkt der Alarmierung des dokumentierenden RM ein NA oder ein TNA ebenfalls alarmiert wurden.\nDienstfahrt und Pause sind organisatorische Einsatzarten, die in keinem Bezug zu einem beabsichtigten oder tatsächlichen Patientenkontakt stehen (beispielsweise Fahrt in die Kfz-Werkstatt). Ein Materialtransport, für den ein Patientenbezug hergestellt werden kann (z.B. Transport eines Inkubators durch einen RTW zu einem anderen Einsatz)\nist nicht mit Dienstfahrt zu kodieren.\nWenn ein RTW von der Leitstelle einen Krankentransportauftrag erhalten hat, ist als EinsatzArt Krankentransport auszuwählen.\nCodes 09-12 nicht im DIVI Protokoll abgebildet\n\nID: 2.16.840.1.113883.2.6.60.9.2.5012--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Gemeindeschluessel",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Gemeindeschluessel",
      "short" : "Gemeindeschlüssel Einsatzort (5013)",
      "definition" : "Amtlicher Gemeindeschlüssel des Einsatzortes\nQuelle ist das Statistische Bundesamt. Der Amtliche Gemeindeschlüssel (AGS) ist ein 8-stelliger Schlüssel zur eindeutigen Identifizierung einer Gemeinde mit den Bestandteilen: Bundesland (2 Stellen), Regierungsbezirk (1 Stelle), Kreis (2 Stellen) und Gemeinde (3 Stellen)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5013--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Postleitzahl",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Postleitzahl",
      "short" : "Postleitzahl Einsatzort (5014)",
      "definition" : "Postleitzahl des Einsatzortes\nPLZ des Einsatzortes - diese ist bei Einsätzen am Wohnort des Patienten zumeist der Versichertenkarte zu entnehmen.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5014--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.GeoEinsatzort",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.GeoEinsatzort",
      "short" : "Geokoordinaten Einsatzort (5015)",
      "definition" : "Geokoordinaten des Einsatzortes; GPS Geo-Koordinaten im Dezimalformat [WGS 84]\nDie Koordinaten werden in der Reihenfolge Breitengrad, Längengrad mit Komma getrennt angegeben.\nFormat: 99.999999,99.999999\n\nID: 2.16.840.1.113883.2.6.60.9.2.5015--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzortTyp",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzortTyp",
      "short" : "Art des Einsatzortes (5016)",
      "definition" : "Beschreibung des Einsatzortes.\nPflicht, außer für Dienstfahrten und Pauseneinsätze\n\nID: 2.16.840.1.113883.2.6.60.9.2.5016--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.RDTransport",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.RDTransport",
      "short" : "Transportierendes Rettungsmittel (5017)",
      "definition" : "Welches Rettungsmittel hat den überwiegenden Anteil des Transports des Patienten (hinsichtlich der Transportstrecke)\ndurchgeführt?\n\"Transport durch NAW\" ist nur auszuwählen, wenn es sich bei dem RM von vornherein um einen NAW gehandelt hat (ein RTW, bei dem der NA den Transport begleitet, bleibt ein RTW)\nBei gemeinsamem Einsatz von RTW und NA identische Dokumentation in RD- und NA-Protokoll Pflicht, außer für Dienstfahrten und Pauseneinsätze\n\nID: 2.16.840.1.113883.2.6.60.9.2.5017--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AerztlBegleit",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AerztlBegleit",
      "short" : "Ärztliche Transportbegleitung (5018)",
      "definition" : "Ärztliche Begleitung\nWurde der Transport ärztlich begleitet? Wenn ja, von wem?\nPflicht für NA- und RD-Protokolle bei Einsätzen mit durchgeführtem Transport Bei gemeinsamem Einsatz von RTW und NA identische Dokumentation in RD- und NA-Protokoll\n\nID: 2.16.840.1.113883.2.6.60.9.2.5018--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.NotarztNachgefordert",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.NotarztNachgefordert",
      "short" : "Notarzt nachgefordert (5019)",
      "definition" : "Physisch anwesender Notarzt wurde nachgefordert\nBetrifft nur die Nachforderung eines physisch anwesenden Notarztes (nicht eines Telenotarztes).\nNA: Wurden Sie nachgefordert?\nRD: Haben Sie einen Notarzt nachgefordert?\nFalls unbekannt: \"nein\" dokumentieren Pflicht, außer für Dienstfahrten und Pauseneinsätze wenn bei Protokolltyp RD eine Einsatzart ausgewählt wurde, die eine primäre Alarmierung eines (physisch anwesendem) NA zum Ausdruck bringt (01, 03, 05, oder 07) ist die Dokumentation NotarztNachgefordert=ja unzulässig.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5019--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.TNANachgefordert",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.TNANachgefordert",
      "short" : "Telenotarzt nachgefordert (5020)",
      "definition" : "Tele-Notarzt wurde nachgefordert\nBetrifft nur die Nachforderung eines Telenotarztes (nicht eines physisch anwesenden Notarztes).\nNA/RD: Haben Sie einen TNA nachgefordert?\nPflicht, außer für Dienstfahrten und Pauseneinsätze wenn bei Protokolltyp RD eine Einsatzart ausgewählt wurde, die eine primäre Alarmierung eines TNA zum Ausdruck bringt (02, 03, 06, oder 07) ist die Dokumentation TNANachgefordert=ja unzulässig.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5020--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.KeinTranspMitPat",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.KeinTranspMitPat",
      "short" : "Kein Transport trotz Patientenkontakt (5021)",
      "definition" : "Grund für Einsatz ohne Transport trotz Patientenkontakt\nPflicht für Einsätze ohne Transport trotz Patientenkontakt nur für Einsätze ohne Transport, aber mit Patientenkontakt; nicht für Einsätze ohne Patientenkontakt (diese sollen unter KeinTranspOhnePat dokumentiert werden)\n02 = primäre Todesfeststellung (ohne CPR): reine Todesfeststellungen ohne Reanimation (Erstbefunde sind erforderlich, Abschlussbefunde/Diagnosen/RD-Maßnahmen sind nicht erforderlich.)\nDer Grund für die nicht durchgeführte Reanimation muss im Feld Reanimationssituation angegeben werden!\nSobald Reanimationsmaßnahmen durchgeführt wurden, darf im Feld KeinTranspMitPat nicht die 02 ausgewählt werden und im Feld Reanimationssituation muss 01 oder 02 oder 03 gewählt werden.\nErfolglose Reanimationen werden mit dem Code 03 = Patient im Einsatzverlauf verstorben dokumentiert.\nWenn Reanimationsmaßnahmen durch andere erfolgten und bei Eintreffen des eigenen RM der ROSC fortbesteht, darf im Feld KeinTranspMitPat nicht die 02 ausgewählt werden und im Feld Reanimationssituation muss 04 gewählt werden.\nDie Dokumentation über das Vorliegen eines Einsatzes ohne Transport trotz stattgehabtem Patientenkontakt erfolgt in Kombination mit dem Feld RDTransport (01 = kein Patiententransport, trotz Patientenkontakt).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5021--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.KeinTranspOhnePat",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.KeinTranspOhnePat",
      "short" : "Kein Transport ohne Patientenkontakt (5022)",
      "definition" : "Grund für Einsatz ohne Transport, da kein Patientenkontakt\nPflicht für Einsätze ohne Transport wegen fehlendem Patientenkontakt nur für Einsätze ohne Patientenkontakt; nicht für Einsätze mit Patientenkontakt ohne Patiententransport (diese müssen unter KeinTranspMitPat dokumentiert werden)\nDie Dokumentation über das Vorliegen eines Einsatzes ohne Transport aufgrund fehlenden Patientenkontakts erfolgt in Kombination mit dem Feld RDTransport (02 = kein Patiententransport, da kein Patientenkontakt).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5022--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.DokRM",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.DokRM",
      "short" : "Dokumentierendes Rettungsmittel (5023)",
      "definition" : "Rettungsmitteltyp des dokumentierenden Rettungsmittels\nCodierung des Rettungsmittels, welches den Einsatz abwickelt und dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5023--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.BeteilRM",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.BeteilRM",
      "short" : "Beteiligte Rettungsmittel (5024)",
      "definition" : "Rettungsmitteltyp/en des/der beteiligten Rettungsmittel/s\nCodierung der am Einsatz beteiligten Rettungsmittel Wird in der Regel durch die Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5024--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AerztlQualifikation",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AerztlQualifikation",
      "short" : "Ärztliche Qualifikation (5025)",
      "definition" : "Fachrichtung/Qualifikation des Notarztes/Transportarztes\nPflicht für NA-Protokolle, außer für Dienstfahrten oder Pauseneinsätze Es ist immer die Fachrichtung/Qualifikation des dokumentierenden Arztes einzutragen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5025--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.StatusPersonal",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.StatusPersonal",
      "short" : "Qualifikation Personal (5026)",
      "definition" : "Status des Personals\nQualifikation des höchstqualifizierten Mitarbeiters auf dem Rettungsmittel. Beim notarztbesetzten Rettungsmittel die des Notarztes, beim nicht NA-besetzten Rettungsmittel die des Rettungsdienstmitarbeitenden.\nPflicht, außer für Dienstfahrten und Pauseneinsätze\n\nID: 2.16.840.1.113883.2.6.60.9.2.5026--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzOrtName",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzOrtName",
      "short" : "Einsatzort (Ort) (5027)",
      "definition" : "Text, Zeichenlimit 50\nBei Einsätzen in Ortschaften Ortsname, sonst Bezeichnung der Straße (7.B. BAB98, B16) oder Name der Gemarkung (z.B. Chiemsee)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5027--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzStrasseName",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzStrasseName",
      "short" : "Einsatzort (Straße) (5028)",
      "definition" : "Text, Zeichenlimit 100\nBei Einsätzen in Ortschaften Straßenname, sonst Wegekilometer der Straße (z.B. Streckenkilometer 122) oder andere nähere Bezeichnung (z.B. Ostufer)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5028--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.KollapsBeobachtet",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.KollapsBeobachtet",
      "short" : "Kollaps beobachtet (5029)",
      "definition" : "Ja, wenn der Moment des Kollapses / der Synkope / des akuten Ereignisses von Umstehnden beobachtet wurde. Nicht ausgefüllt wird wie nein behandelt\n\nID: 2.16.840.1.113883.2.6.60.9.2.5029--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AnkunftVorRettungsdienst",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AnkunftVorRettungsdienst",
      "short" : "Notarzt vor Rettungsdienst eingetroffen (5030)",
      "definition" : "J/N, wenn Notarzt und Rettungsdienst zu getrennten Zeitpunkten am Einsatzort angekommen sind. Nicht ausgefüllt wird gewertet, wie unbekannt gewertet.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5030--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.NotarztName",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.NotarztName",
      "short" : "Name Notärztin oder Notarzt (5031)",
      "definition" : "Text, Zeichenlimit 100\nKlartext Name des Notarztes, ggf. mit Vornamen und Titel\n\nID: 2.16.840.1.113883.2.6.60.9.2.5031--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AssistenzName",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AssistenzName",
      "short" : "Name Assistenz (5032)",
      "definition" : "Text, Zeichenlimit 100\nKlartext Name des höchstqualifizierten Assistenten, ggf. mit Vornamen und Berufsbezeichnung\n\nID: 2.16.840.1.113883.2.6.60.9.2.5032--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.TeamName",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.TeamName",
      "short" : "Weitere Teammitglieder (5033)",
      "definition" : "Text, Zeichenlimit 100\nGgf. weitere Teammitglieder erfassen, durch Kommata getrennt\n\nID: 2.16.840.1.113883.2.6.60.9.2.5033--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.RufnameFahrzeug",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.RufnameFahrzeug",
      "short" : "Funkrufname Fahrzeug (5034)",
      "definition" : "Text, Zeichenlimit 50\nRufname des Fahrzeugs, dessen Einsatz hier dokumentiert wird. Steigt der dokumentierende Notarzt um, so werden hier beide Rufnamen angegeben.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5034--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.FehleinsatzGrund",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.FehleinsatzGrund",
      "short" : "Grund Fehleinsatz (5035)",
      "definition" : "Gründe, warum im gegebenen Fall kein Patient behandelt werden konnte bzw. warum ein anders gearteter Einsatz (Geräte-Zubringer etc.) nicht erfolgreich abgeschlossen werden konnte\n\nID: 2.16.840.1.113883.2.6.60.9.2.5035--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Dokumentierend",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Dokumentierend",
      "short" : "Dokumentierende Person (5036)",
      "definition" : "Text, Zeichenlimit 100\nVorname, Name + ggf. Titel und Funktion des Dokumentierenden/Dokumentationsverantwortlichen, ggf. auch siehe NotarztName oder siehe AssistenzName\n\nID: 2.16.840.1.113883.2.6.60.9.2.5036--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf",
      "short" : "Zeiten Einsatzablauf (5037)",
      "definition" : "Kapitel Zeiten Einsatzablauf\n\nID: 2.16.840.1.113883.2.6.60.9.2.5037--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.Einsatzdatum",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.Einsatzdatum",
      "short" : "Einsatzdatum (5038)",
      "definition" : "Einsatzdatum\nEinsatzdatum bezieht sich auf den Zeitpunkt der Alarmierung.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5038--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "date"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.SymptombeginnVor24h",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.SymptombeginnVor24h",
      "short" : "Symptombeginn länger als 24 h (5039)",
      "definition" : "Bestehen die Symptome länger als 24 Stunden oder ist dies unbekannt?\nPflicht für NA-Protokolle bei Primäreinsätzen, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine primäre Todesfeststellung (ohne CPR) oder eine Hilfeleistung oder eine Unterstützung eines anderen RM handelt.\nPflicht für RD-Protokolle bei Primäreinsätzen ohne erkennbare Beteiligung eines physisch anwesenden NA, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine primäre Todesfeststellung (ohne CPR) oder eine Hilfeleistung oder eine Unterstützung eines anderen RM handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5039--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.Symptombeginn",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.Symptombeginn",
      "short" : "Zeitpunkt Symptombeginn (5040)",
      "definition" : "Ereigniszeitpunkt, Unfallzeitpunkt, Kollapszeitpunkt,; Zeitpunkt Symptom-/Beschwerdebeginn\nWenn der Symptombeginn bzw. Unfall-/Ereignis-/Kollapszeitpunkt (bekannt oder geschätzt) innerhalb von 24 Stunden vor Alarmierung liegt, ist die Uhrzeit hier anzugeben.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5040--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.SymptombeginnGesichert",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.SymptombeginnGesichert",
      "short" : "Symptombeginn gesichert oder geschätzt (5041)",
      "definition" : "Ist der Symptombeginn gesichert oder geschätzt?\nGibt es belastbare Angaben zum Symptombeginn durch Patienten, Angehörige, Zeugen, etc.?\nPflicht, wenn Symptombeginn innerhalb der letzten 24 Stunden.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5041--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitNotfallmeldung",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitNotfallmeldung",
      "short" : "Eingang Notruf (5042)",
      "definition" : "Zeitpunkt Eingang Notfallmeldung in LST\nDefinition: Zeitpunkt des Anrufes (Aufschaltzeitpunkt aus Leitstellen-Datensatz)\nWird in der Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5042--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAlarm",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAlarm",
      "short" : "Alarmierung (5043)",
      "definition" : "Zeitpunkt Alarm/Auftragsvergabe\nDefinition: Auslösung Alarm durch LST Wird in der Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5043--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAusruecken",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAusruecken",
      "short" : "Ausrücken (Status 3) (5044)",
      "definition" : "Zeitpunkt Abfahrt/Abflug Standort; Status 3\nDefinition: Ausrücken des einsatzklaren Rettungsmittels (Besatzung komplett!)\nWird in der Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5044--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAnkunftEinsatzort",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAnkunftEinsatzort",
      "short" : "Ankunft Einsatzort (Status 4) (5045)",
      "definition" : "Zeitpunkt Ankunft Einsatzort; Status 4\nDefinition: Ankunft des dokumentierenden RM am Einsatzort.\nWird in der Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5045--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAnkunftPatientPatientenkontakt",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAnkunftPatientPatientenkontakt",
      "short" : "Ankunft beim Patienten (5046)",
      "definition" : "Zeitpunkt Ankunft Patient\nDefinition: Ankunft der Rettungsmittelbesatzung beim Patienten bzw. Beginn der Übernahme des Patienten bei Sekundäreinsätzen.\nPflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder die Unterstützung eines anderen RM handelt.\nPflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport oder um eine Hilfeleistung oder die Unterstützung eines anderen RM handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5046--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitTransportbeginn",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitTransportbeginn",
      "short" : "Transportbeginn (Status 7) (5047)",
      "definition" : "Zeitpunkt Transportbeginn; Status 7\nDefinition: Beginn des Patiententransportes.\nWird in der Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5047--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitEintreffenTransportziel",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitEintreffenTransportziel",
      "short" : "Ankunft Transportziel (Status 8) (5048)",
      "definition" : "Zeitpunkt Eintreffen Transportziel; Status 8\nDefinition: Fahrzeug trifft am Transportziel ein Wird in der Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5048--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitUebergabePatient",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitUebergabePatient",
      "short" : "Patientenübergabe (5049)",
      "definition" : "Übergabe des Patienten an Weiterbehandler\nDefinition: Übergabe an Personal der Zielklinik/Praxis oder Übergabe an anderes Rettungsmittel (Übergang der Verantwortung für den Patienten).\nBei Einsätzen ohne Patiententransport optional als Abschluss der Behandlung.\nPflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat (Übergabezeitpunkt an Klinik bzw. an anderes transportierendes RM, wenn dokumentierender NA den Transport nicht begleitet)\nPflicht für RD-Protokolle, wenn ein Patiententransport durch das dokumentierende RM stattgefunden hat und keine notärztliche Begleitung erfolgt bzw. die Begleitung ausschließlich durch einen TNA durchgeführt wurde.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5049--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitEinsatzende",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitEinsatzende",
      "short" : "Einsatzende (5050)",
      "definition" : "Zeitpunkt Einsatzende\nDefinition: Einsatz ist abgeschlossen (inkl. aller mit dem Einsatz zusammenhängenden Arbeiten wie z.B.\nDesinfektionstätigkeiten und Dokumentation).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5050--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten",
      "short" : "Patientendaten (5051)",
      "definition" : "Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.\nPflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich beim dokumentierenden Rettungsmittel um einen Krankentransport, eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5051--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Alter",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Alter",
      "short" : "Alter (5052)",
      "definition" : "Alter des Patienten Spezifische Dokumentation für Kinder unter einem Monat (siehe Codes) Angabe in vollendeten Jahren und Lebensmonaten (Bezugspunkt ist die Eintreffzeit). Ab dem 29. Lebenstag gilt der erste Lebensmonat als vollendet. In diesem Fall ist der Wert 000:01 zu übermitteln Wenn das Alter nicht bekannt ist, soll es geschätzt werden. Auch in seltenen Fällen, wenn die Schätzung des Alters schwierig ist, soll trotzdem eine grobe Vermutung dokumentiert werden Wertebereich: 000:01 bis 125:00 (Jahre:Monate) Exportformat MIND: JJJ:MM (Jahre:Monate), Wertebereich 000:01 bis 125:00; 999:00 = Neugeboren (Geburt bis 28. Tag).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5052--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.ValiditaetAlter",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.ValiditaetAlter",
      "short" : "Alter gesichert oder geschätzt (5053)",
      "definition" : "Ist das Alter gesichert oder geschätzt?\n\nID: 2.16.840.1.113883.2.6.60.9.2.5053--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Geschlecht",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Geschlecht",
      "short" : "Geschlecht (5054)",
      "definition" : "Geschlecht des Patienten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5054--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatName",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatName",
      "short" : "Nachname (5055)",
      "definition" : "Text, Zeichenlimit 50\nName des Patienten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5055--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatPseudonym",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatPseudonym",
      "short" : "Pseudonym verwendet (5056)",
      "definition" : "Ja, wenn Patientenname nicht bekannt und ein Pseudonym (ggf. Zählnummer bei MANV) gewählt wurde.\nKeine Angabe wird wie Nein gewertet, sofern ein Name eingetragen ist\n\nID: 2.16.840.1.113883.2.6.60.9.2.5056--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatVorname",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatVorname",
      "short" : "Vorname (5057)",
      "definition" : "Text, Zeichenlimit 50\nVorname des Patienten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5057--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatGebDat",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatGebDat",
      "short" : "Geburtsdatum (5058)",
      "definition" : "Datum, Format: TT/MM/JJJJ (10 Zeichen)\nGeburtsdatum des Patienten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5058--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "date"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.GebDatGeschaetzt",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.GebDatGeschaetzt",
      "short" : "Geburtsdatum geschätzt (5059)",
      "definition" : "Ja, wenn Geburtsdatum geschätzt wurde. Keine Angabe wird wie Nein gewertet, sofern ein Geburtsdatum eingetragen ist\n\nID: 2.16.840.1.113883.2.6.60.9.2.5059--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Strasse",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Strasse",
      "short" : "Wohnadresse Straße (5060)",
      "definition" : "Text, Zeichenlimit 100\nStrasse des Wohnorts des Patienten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5060--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Plz",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Plz",
      "short" : "Wohnadresse Postleitzahl (5061)",
      "definition" : "Text, Zeichenlimit 10\nPostleitzahl des Wohnorts des Patienten Text weil Zahl die Länderkennung (z.B. D-) bei länderübergreifenden Einsätzen nicht erlauben würde\n\nID: 2.16.840.1.113883.2.6.60.9.2.5061--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Ort",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Ort",
      "short" : "Wohnadresse Ort (5062)",
      "definition" : "Text, Zeichenlimit 50\nOrt des Wohnorts des Patienten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5062--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Kasse",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Kasse",
      "short" : "Krankenkasse (5063)",
      "definition" : "Text, Zeichenlimit 50\nKrankenkasse des Patienten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5063--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.KasseNr",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.KasseNr",
      "short" : "Kassennummer (5064)",
      "definition" : "Text, Zeichenlimit 50\nKrankenkassen-Nummer der Krankenkasse des Patienten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5064--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.VersNr",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.VersNr",
      "short" : "Versichertennummer (5065)",
      "definition" : "Text, Zeichenlimit 50\nVersicherungs-Nummer des Patienten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5065--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Notfallgeschehen",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Notfallgeschehen",
      "short" : "Notfallgeschehen und Anamnese (5066)",
      "definition" : "Text, Zeichenlimit 2000\nAnamnese, klinische Untersuchung und weitere relevante Angaben zum Einsatz, sofern diese im Protokoll nicht an anderer Stelle erfasst werden können (Beispiel: Anwesenheit von aggressiven Angehörigen, Behinderung durch Schaulustige etc.)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5066--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.BMIunter40",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.BMIunter40",
      "short" : "BMI unter 40 (5067)",
      "definition" : "Ja, wenn geschätzter Body-Mass-Index kleiner als 40 ist. Nein, wenn geschätzter Body-Mass-Index gleich oder größer als 40 ist.\nKeine Angabe wird nicht gewertet\n\nID: 2.16.840.1.113883.2.6.60.9.2.5067--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Versorgungssituation",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Versorgungssituation",
      "short" : "Versorgungssituation vor dem Notfall (5068)",
      "definition" : "Angaben zur Versorgungssituation des Patienten vor dem Einsatzereignis\n\nID: 2.16.840.1.113883.2.6.60.9.2.5068--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.AntikoagulanzienVorEreignis",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.AntikoagulanzienVorEreignis",
      "short" : "Antikoagulation vor dem Notfall (5069)",
      "definition" : "Angaben zur Einnahme von Antikoagulantien durch den Patienten vor dem Einsatzereignis\n\nID: 2.16.840.1.113883.2.6.60.9.2.5069--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Ersthelfermassnahmen",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Ersthelfermassnahmen",
      "short" : "Ersthelfermaßnahmen (5070)",
      "definition" : "Angaben zum Einsatz von Ersthelfermaßnahmen vor dem Eintreffen professioneller Hilfe\n\nID: 2.16.840.1.113883.2.6.60.9.2.5070--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Dialysepflichtigkeit",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Dialysepflichtigkeit",
      "short" : "Dialysepflicht (5071)",
      "definition" : "Ja, wenn beim Patienten vor dem Einsatzereignis Dialysepflichtigkeit bestand. Keine Angabe wird wie Nein gewertet\n\nID: 2.16.840.1.113883.2.6.60.9.2.5071--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Infektiositaet",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Infektiositaet",
      "short" : "Bekannte Infektiosität (5072)",
      "definition" : "Ja, wenn beim Patienten vor dem Einsatzereignis gesundheits- bzw. hygienisch relevante, chronische Infektionen bekannt waren. Keine Angabe wird wie Nein gewertet\n\nID: 2.16.840.1.113883.2.6.60.9.2.5072--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.VitalProblem",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.VitalProblem",
      "short" : "Vitale Probleme (cABCDE) (5073)",
      "definition" : "Auflistung der vital bedrohlichen Probleme des Patienten nach dem cABCDE-Schema\n\nID: 2.16.840.1.113883.2.6.60.9.2.5073--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde",
      "short" : "Erste Messwerte und Befunde (5074)",
      "definition" : "Erste gemessenene Werte bzw. erste erhobene Befunde\nPflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.\nPflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport, eine Hilfeleistung, eine Unterstützung eines anderen Rettungsmittels oder um eine Verlegung mit physisch anwesendem Notarzt handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5074--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Bewusstsein1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Bewusstsein1",
      "short" : "Bewusstseinslage (5075)",
      "definition" : "Bewusstseinslage\nEs ist die jeweils beste Ausprägung zu wählen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5075--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GlasgowComaScale1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GlasgowComaScale1",
      "short" : "GCS (5076)",
      "definition" : "Glasgow Coma Scale Bei Seitendifferenz bessere Seite Wertebereich: 3 bis 15\n\nID: 2.16.840.1.113883.2.6.60.9.2.5076--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.NeurologischeAuffaelligkeiten1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.NeurologischeAuffaelligkeiten1",
      "short" : "Neurologische Auffälligkeiten (5077)",
      "definition" : "Neurologische Auffälligkeiten sNIHSS-EMS Items und BEFAST werden abgebildet. die Dokumentation von Schweregraden und der Körperseite ist im MIND nicht vorgesehen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5077--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.SystolischerBlutdruck1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.SystolischerBlutdruck1",
      "short" : "Blutdruck systolisch (5078)",
      "definition" : "Systolischer Blutdruck; Messwert in mmHg Bedeutet RR-Messung durchgeführt, wenn Angabe im Wertebereich oder 999. Wertebereich: 0 bis 300\n\nID: 2.16.840.1.113883.2.6.60.9.2.5078--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.EKGBefund1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.EKGBefund1",
      "short" : "EKG-Befund (5079)",
      "definition" : "EKG-Befund\nHier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).\nFür QS wird EKG als durchgeführt gewertet, wenn Angabe ungleich -1.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5079--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Herzfrequenz1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Herzfrequenz1",
      "short" : "Herzfrequenz (5080)",
      "definition" : "Herzfrequenz; Messwert in /min Vom Monitor abgelesene Herzfrequenz pro Minute (ggf. palpatorisch oder pulsoximetrisch bestimmte Pulsfrequenz, wenn kein EKG abgeleitet wurde). Wertebereich: 0 bis 300\n\nID: 2.16.840.1.113883.2.6.60.9.2.5080--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Atemfrequenz1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Atemfrequenz1",
      "short" : "Atemfrequenz (5081)",
      "definition" : "Atemfrequenz; Messwert in /min Ausgezählte oder vom Monitor abgelesene Atemfrequenz pro Minute. Wertebereich: 0 bis 98\n\nID: 2.16.840.1.113883.2.6.60.9.2.5081--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Sauerstoffsaettigung1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Sauerstoffsaettigung1",
      "short" : "Sauerstoffsättigung (SpO₂) (5082)",
      "definition" : "Sauerstoffsättigung; Messwert in % Bedeutet Pulsoxymetrie durchgeführt, wenn Angabe im Wertebereich oder 999. Der Erstbefund der Sauerstoffsättigung sollte möglichst vor Therapie mit Sauerstoff ermittelt werden. Wertebereich: 0 bis 100\n\nID: 2.16.840.1.113883.2.6.60.9.2.5082--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Rekapillarisierungszeit",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Rekapillarisierungszeit",
      "short" : "Rekapillarisierungszeit (5083)",
      "definition" : "Rekapillarisierungszeit; Messwert in s Wertebereich: 1 bis 10\n\nID: 2.16.840.1.113883.2.6.60.9.2.5083--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Schmerzempfinden1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Schmerzempfinden1",
      "short" : "Schmerz (NRS) (5084)",
      "definition" : "Schmerzempfinden nach Numerischer Rating Scala (NRS) Erstbefund des Schmerzempfindens vor dem Einleiten von Maßnahmen. Wertebereich: 0 bis 10\n\nID: 2.16.840.1.113883.2.6.60.9.2.5084--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Schmerzerleben",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Schmerzerleben",
      "short" : "Schmerz tolerabel (5085)",
      "definition" : "Mit dem Schmerzerleben soll der subjektive Bedarf eines Patienten nach einer Schmerztherapie zum Ausdruck gebracht werden und damit deren Indikation dokumentiert werden.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5085--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Blutzuckerwert1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Blutzuckerwert1",
      "short" : "Blutzucker (5086)",
      "definition" : "Blutzucker; Messwert in mg/dl bzw. mmol/l Bedeutet Blutzuckermessung durchgeführt, wenn Angabe im Wertebereich, 997, 998 oder 999 Wertebereich: 0 bis 900 bei Einheit mg/dl Wertebereich: 0.0 bis 50.0 bei Einheit mmol/l\n\nID: 2.16.840.1.113883.2.6.60.9.2.5086--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.BlutzuckerEinheit",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.BlutzuckerEinheit",
      "short" : "Einheit Blutzucker (5087)",
      "definition" : "Ermöglicht die Dokumentation der im jeweiligen Bundesland / Rettungsdienstbereich gültigen Maßeinheit für den Blutzuckerwert\n\nID: 2.16.840.1.113883.2.6.60.9.2.5087--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Temperatur",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Temperatur",
      "short" : "Körpertemperatur (5088)",
      "definition" : "Temperatur; Messwert in Grad Celsius Bedeutet Temperatur-Messung durchgeführt, wenn Angabe im Wertebereich oder 99.9. Keine explizite Ortsangabe, wenn möglich zentral (Tympanon) Wertebereich: 20.0 bis 50.0\n\nID: 2.16.840.1.113883.2.6.60.9.2.5088--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Atmung1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Atmung1",
      "short" : "Atmung (klinisch) (5089)",
      "definition" : "Klinische Befunde Atmung\nHier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5089--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Hautbefunde",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Hautbefunde",
      "short" : "Hautbefund (5090)",
      "definition" : "Hautbefunde\n\nID: 2.16.840.1.113883.2.6.60.9.2.5090--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Psyche1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Psyche1",
      "short" : "Psychischer Zustand (5091)",
      "definition" : "Psychischer Zustand\nHier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5091--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Pupillenweite1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Pupillenweite1",
      "short" : "Pupillenweite (5092)",
      "definition" : "Pupillenweite\nEs ist die klinisch relevanteste Ausprägung zu dokumentieren\n\nID: 2.16.840.1.113883.2.6.60.9.2.5092--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Lichtreaktion1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Lichtreaktion1",
      "short" : "Lichtreaktion (5093)",
      "definition" : "Lichtreaktion\n\nID: 2.16.840.1.113883.2.6.60.9.2.5093--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.EtCO2Wert1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.EtCO2Wert1",
      "short" : "etCO₂ unter Beatmung (5094)",
      "definition" : "erster gemessener etCO2 Wert (unter Beatmung in mmHg gemessen) Bedeutet Kapnometrie durchgeführt, wenn Angabe im Wertebereich oder 999. Pflicht, wenn eine Atemwegssicherung oder eine maschinelle invasive Beatmung (unterstützt oder kontrolliert) dokumentiert ist . Wertebereich: 0 bis 120\n\nID: 2.16.840.1.113883.2.6.60.9.2.5094--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ZeitErsteWerte",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ZeitErsteWerte",
      "short" : "Zeitpunkt Erstbefund (5095)",
      "definition" : "Angabe von Datum und Uhrzeit\nZeit zu der begonnen wurde, die die ersten Werte des Kapitels ErsteMesswerteNeuro erfasst wurden\n\nID: 2.16.840.1.113883.2.6.60.9.2.5095--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSAugenOeffnen1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSAugenOeffnen1",
      "short" : "GCS Augenöffnen (5096)",
      "definition" : "Erste Werte: GCS-Stadium für Augen öffnen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5096--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSVerbaleReaktion1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSVerbaleReaktion1",
      "short" : "GCS verbale Reaktion (5097)",
      "definition" : "Erste Werte: GCS-Stadium für Beste verbale Reaktion\n\nID: 2.16.840.1.113883.2.6.60.9.2.5097--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischArmRechts1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischArmRechts1",
      "short" : "GCS Motorik Arm rechts (5098)",
      "definition" : "Erste Werte: GCS-Stadium für Beste motorische Reaktion am rechten Arm\n\nID: 2.16.840.1.113883.2.6.60.9.2.5098--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischArmLinks1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischArmLinks1",
      "short" : "GCS Motorik Arm links (5099)",
      "definition" : "Erste Werte: GCS-Stadium für Beste motorische Reaktion am linken Arm\n\nID: 2.16.840.1.113883.2.6.60.9.2.5099--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischBeinRechts1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischBeinRechts1",
      "short" : "GCS Motorik Bein rechts (5100)",
      "definition" : "Erste Werte: GCS-Stadium für Beste motorische Reaktion am rechten Bein\n\nID: 2.16.840.1.113883.2.6.60.9.2.5100--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischBeinLinks1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischBeinLinks1",
      "short" : "GCS Motorik Bein links (5101)",
      "definition" : "Erste Werte: GCS-Stadium für Beste motorische Reaktion am linken Bein\n\nID: 2.16.840.1.113883.2.6.60.9.2.5101--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.NeurologischeAuffaelligkeitenSonstige1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.NeurologischeAuffaelligkeitenSonstige1",
      "short" : "Sonstige neurologische Auffälligkeiten (5102)",
      "definition" : "Text, Zeichenlimit 200\nErste Werte: Text für sonstige neurologische Auffälligkeiten, die im strukturierten Bereich nicht erfasst werden können.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5102--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungArmRechts1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungArmRechts1",
      "short" : "Kraft Arm rechts (5103)",
      "definition" : "Erste Werte: Kraft der Extremitätenbewegung des rechten Armes\n\nID: 2.16.840.1.113883.2.6.60.9.2.5103--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungArmLinks1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungArmLinks1",
      "short" : "Kraft Arm links (5104)",
      "definition" : "Erste Werte: Kraft der Extremitätenbewegung des linken Armes\n\nID: 2.16.840.1.113883.2.6.60.9.2.5104--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungBeinRechts1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungBeinRechts1",
      "short" : "Kraft Bein rechts (5105)",
      "definition" : "Erste Werte: Kraft der Extremitätenbewegung des rechten Beines\n\nID: 2.16.840.1.113883.2.6.60.9.2.5105--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungBeinLinks1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungBeinLinks1",
      "short" : "Kraft Bein links (5106)",
      "definition" : "Erste Werte: Kraft der Extremitätenbewegung des linken Beines\n\nID: 2.16.840.1.113883.2.6.60.9.2.5106--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.PupillenweiteRechts1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.PupillenweiteRechts1",
      "short" : "Pupillenweite rechts (5107)",
      "definition" : "Erste Werte: Beurteilung der Pupillenweite rechts\n\nID: 2.16.840.1.113883.2.6.60.9.2.5107--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.PupillenweiteLinks1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.PupillenweiteLinks1",
      "short" : "Pupillenweite links (5108)",
      "definition" : "Erste Werte: Beurteilung der Pupillenweite links\n\nID: 2.16.840.1.113883.2.6.60.9.2.5108--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.LichtreaktionRechts1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.LichtreaktionRechts1",
      "short" : "Lichtreaktion rechts (5109)",
      "definition" : "Erste Werte: Beurteilung der Pupillenreaktion rechts\n\nID: 2.16.840.1.113883.2.6.60.9.2.5109--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.LichtreaktionLinks1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.LichtreaktionLinks1",
      "short" : "Lichtreaktion links (5110)",
      "definition" : "Erste Werte: Beurteilung der Pupillenreaktion links\n\nID: 2.16.840.1.113883.2.6.60.9.2.5110--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.DiastolischerBlutdruck1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.DiastolischerBlutdruck1",
      "short" : "Blutdruck diastolisch (5111)",
      "definition" : "Zahl Erste Werte: Diastolischer Blutdruck Wertebereich: 0 bis 250\n\nID: 2.16.840.1.113883.2.6.60.9.2.5111--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.SauerstoffsaettigungRaumluft1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.SauerstoffsaettigungRaumluft1",
      "short" : "SpO₂ bei Raumluft gemessen (5112)",
      "definition" : "Erste Werte: Ja = Sauerstoffsättigung bei Raumluft gemessen, Nein = Sauerstoffsättigung unter O2-Gabe gemessen, leer = Wertung wie bei Raumluft-Messung\n\nID: 2.16.840.1.113883.2.6.60.9.2.5112--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.HerzfrequenzRhythmisch1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.HerzfrequenzRhythmisch1",
      "short" : "Herzaktion rhythmisch (5113)",
      "definition" : "Erste Werte: Ja = Herzaktion rhythmisch, Nein = Herzaktion arrhythmisch, leer = unbekannt\n\nID: 2.16.840.1.113883.2.6.60.9.2.5113--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.qSOFA",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.qSOFA",
      "short" : "qSOFA-Score (5114)",
      "definition" : "Wert des qSOFA bei Beginn des Einsatzes Wertebereich: 00 bis 03\n\nID: 2.16.840.1.113883.2.6.60.9.2.5114--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.NEWS2Score",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.NEWS2Score",
      "short" : "NEWS2-Score (5115)",
      "definition" : "NEWS2 Score-Wert für Sepsisverdacht zu Beginn des Einsatzes Wertebereich: 00 bis 20\n\nID: 2.16.840.1.113883.2.6.60.9.2.5115--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung",
      "short" : "Erstbefunde Verlegung (5116)",
      "definition" : "Pflicht für NA-Protokolle, wenn eine Verlegung mit physisch anwesendem NA oder ein Intensivtransport stattfindet.\n(Für RD-Protokolle ist dieses Kapitel nie Pflicht.)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5116--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.VBeatmung",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.VBeatmung",
      "short" : "Beatmung bei Verlegung (5117)",
      "definition" : "Beatmung (außer Heimbeatmung)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5117--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.VBeatmungDetail",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.VBeatmungDetail",
      "short" : "Differenzierte Beatmung (FiO₂ > 0,4) (5118)",
      "definition" : "differenzierte Beatmung\nDifferenzierte Beatmung bedeutet FiO2 > 0,4.\nPflicht, wenn im Kapitel \"Erstbefunde Verlegung\" eine Beatmung dokumentiert wurde.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5118--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.KatecholaminPflicht",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.KatecholaminPflicht",
      "short" : "Katecholaminpflichtig (5119)",
      "definition" : "Katecholaminpflichtigkeit\n\nID: 2.16.840.1.113883.2.6.60.9.2.5119--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.KatecholaminTherapie",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.KatecholaminTherapie",
      "short" : "Mehr als ein Katecholamin (5120)",
      "definition" : "differenzierte Katecholamin-Therapie\nDifferenzierte Katecholamin-Therapie bedeutet mehr als ein Katecholamin.\nPflicht, wenn im Kapitel \"Erstbefunde Verlegung\" eine Katecholaminpflichtigkeit dokumentiert wurde.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5120--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.FortlaufendSedierung",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.FortlaufendSedierung",
      "short" : "Laufende Sedierung oder Narkose (5121)",
      "definition" : "fortlaufende Sedierung/Narkose\n\nID: 2.16.840.1.113883.2.6.60.9.2.5121--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.VigilanzMinderung",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.VigilanzMinderung",
      "short" : "Vigilanzminderung (GCS < 9) (5122)",
      "definition" : "deutliche Vigilanzminderung mit Einschränkung von Schutzreflexen\nDeutliche Vigilanzminderung mit Einschränkung von Schutzreflexen gilt bei GCS < 9.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5122--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.InvasivBlutdruck",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.InvasivBlutdruck",
      "short" : "Invasive Blutdruckmessung (5123)",
      "definition" : "invasive Blutdruckmessung\n\nID: 2.16.840.1.113883.2.6.60.9.2.5123--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.SpezDevices",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.SpezDevices",
      "short" : "Spezielle Devices (5124)",
      "definition" : "spezielle Devices\nSiehe Exporthinweise zu Option \"Sonstige\".\n\nID: 2.16.840.1.113883.2.6.60.9.2.5124--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.AnzahlPerfusor",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.AnzahlPerfusor",
      "short" : "Anzahl Perfusoren (5125)",
      "definition" : "Anzahl der Perfusoren; Einstellige numerische Angabe (0 bis 9)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5125--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt",
      "short" : "Einschätzung ärztliche Verlegungsbegleitung (5126)",
      "definition" : "Pflicht für NA-Protokolle, wenn laut Feld EinsatzArt eine Verlegung mit physisch anwesendem NA oder ein Intensivtransport stattfindet.\n(Für RD-Protokolle ist dieses Kapitel nie Pflicht.)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5126--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt.IndikationArztbegleitung",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt.IndikationArztbegleitung",
      "short" : "Indikation Arztbegleitung (5127)",
      "definition" : "Indikation Arztbegleitung gegeben\n\nID: 2.16.840.1.113883.2.6.60.9.2.5127--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt.ZDringlichkeit",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt.ZDringlichkeit",
      "short" : "Zeitliche Dringlichkeit (5128)",
      "definition" : "Einschätzung der zeitlichen Dringlichkeit durch; Transportarzt\n\nID: 2.16.840.1.113883.2.6.60.9.2.5128--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt.IndikationIT",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt.IndikationIT",
      "short" : "Indikation Intensivtransport (5129)",
      "definition" : "Indikation Intensivtransport\nSiehe Exporthinweise zu Option \"Sonstige\".\nDie Antwort NEIN ist implausibel, wenn im Kapitel \"ErstbefundeVerlegung\" sowohl eine Beatmung als auch eine Katecholaminpflichtigkeit dokumentiert sind.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5129--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen",
      "short" : "Diagnosen (5130)",
      "definition" : "Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.\nPflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.\nHinweis für BW: Wenn eine Diagnose, für die ein Indikator zur Eignung der Zielklinik oder zur leitliniengerechten Versorgung dieser Diagnose existiert, im Diagnosen-Feld dokumentiert ist, wird auch eine entsprechend geeignete Zielklinik und leitliniengerechte Versorgung erwartet. Eher unwahrscheinliche Differentialdiagnosen sollen im Freitext dokumentiert werden.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5130--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Diagnose",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Diagnose",
      "short" : "Verdachtsdiagnosen (5131)",
      "definition" : "Verdachtsdiagnose(n) Hier sollen nur einsatzrelevante Diagnosen und keine Vorerkrankungen dokumentiert werden. (Verdachts-)Diagnose der Notärztin/des Notarztes bzw. der Notfallsanitäterin/des Notfallsanitäters Verstorbene Patienten können mit 1220 = Herz-Kreislauf-Stillstand oder 1813 = SIDS codiert werden. Bei einer Anaphylaxie Grad 4 soll zusätzlich die Diagnose 1220 = Herz-Kreislauf-Stillstand dokumentiert werden. Bei tödlichen Verletzungen soll zusätzlich die Diagnose 1220 = Herz-Kreislauf-Stillstand dokumentiert werden. Bitte die Differenzierung zwischen hypertensivem Notfall (mit Organschäden und Lebensgefahr, z.B. AP- Beschwerden, Lungenödem, neurologische Symptome) und hypertensiver Entgleisung (ohne Organschäden/Lebensgefahr) beachten!\n\nID: 2.16.840.1.113883.2.6.60.9.2.5131--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeZNS",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeZNS",
      "short" : "Sonstige Diagnose ZNS (5132)",
      "definition" : "Text, Zeichenlimit 200\nRaum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich ZNS- Erkrankungen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5132--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeHerzKreislauf",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeHerzKreislauf",
      "short" : "Sonstige Diagnose Herz-Kreislauf (5133)",
      "definition" : "Text, Zeichenlimit 200\nRaum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich Herz/Kreislauf-Erkrankungen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5133--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeAtmung",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeAtmung",
      "short" : "Sonstige Diagnose Atmung (5134)",
      "definition" : "Text, Zeichenlimit 200\nRaum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich Erkrankungen der Atmungsorgane\n\nID: 2.16.840.1.113883.2.6.60.9.2.5134--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeAbdomen",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeAbdomen",
      "short" : "Sonstige Diagnose Abdomen (5135)",
      "definition" : "Text, Zeichenlimit 200\nRaum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich abdominelle Erkrankungen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5135--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigePsychiatrie",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigePsychiatrie",
      "short" : "Sonstige Diagnose Psychiatrie (5136)",
      "definition" : "Text, Zeichenlimit 200\nRaum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich psychiatrische Erkrankungen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5136--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeStoffwechsel",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeStoffwechsel",
      "short" : "Sonstige Diagnose Stoffwechsel (5137)",
      "definition" : "Text, Zeichenlimit 200\nRaum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich Stoffwechsel- Erkrankungen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5137--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigePaediatrie",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigePaediatrie",
      "short" : "Sonstige Diagnose Pädiatrie (5138)",
      "definition" : "Text, Zeichenlimit 200\nRaum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich pädiatrische Erkrankungen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5138--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeGynaekologie",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeGynaekologie",
      "short" : "Sonstige Diagnose Gynäkologie (5139)",
      "definition" : "Text, Zeichenlimit 200\nRaum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich gynäkologische Erkrankungen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5139--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeSonstige",
      "short" : "Sonstige Diagnose, übrige (5140)",
      "definition" : "Text, Zeichenlimit 200\nRaum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich sonstiger Erkrankungen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5140--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Heimbeatmung",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Heimbeatmung",
      "short" : "Heimbeatmung (5141)",
      "definition" : "Ja = Heimbeatmung verfügbar bzw. genutzt, Nein = keine Heimbeatmung verfügbar bzw. genutzt, leer = unbekannt\n\nID: 2.16.840.1.113883.2.6.60.9.2.5141--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Heimsauerstoff",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Heimsauerstoff",
      "short" : "Heimsauerstoff (5142)",
      "definition" : "Ja = Heimsauerstoff verfügbar bzw. genutzt, Nein = kein Heimsauerstoff verfügbar bzw. genutzt, leer = unbekannt\n\nID: 2.16.840.1.113883.2.6.60.9.2.5142--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Erstdiagnosen",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Erstdiagnosen",
      "short" : "Erstdiagnosen (Freitext) (5143)",
      "definition" : "Text, Zeichenlimit 500\nRaum für frei formulierbare Diagnosen und Symptome\n\nID: 2.16.840.1.113883.2.6.60.9.2.5143--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails",
      "short" : "Verletzungen im Detail (5144)",
      "definition" : "Pflicht für NA- und RD-Protokolle, wenn mindestens eine Verletzung aus Diagnosecodeliste mit führender 2 vorhanden.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5144--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Verletzungsmuster",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Verletzungsmuster",
      "short" : "Verletzungsmuster (5145)",
      "definition" : "Verletzungsmuster\nPolytrauma: Gleichzeitig entstandene Verletzungen mehrerer Körperregionen oder Organsysteme, wobei wenigstens eine Verletzung oder die Kombination mehrerer lebensbedrohlich ist.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5145--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallursache",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallursache",
      "short" : "Unfallursache (5146)",
      "definition" : "Unfallursache\n\nID: 2.16.840.1.113883.2.6.60.9.2.5146--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallmechanismus",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallmechanismus",
      "short" : "Unfallmechanismus (5147)",
      "definition" : "Unfallmechanismus\n\nID: 2.16.840.1.113883.2.6.60.9.2.5147--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallhergang",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallhergang",
      "short" : "Unfallhergang (5148)",
      "definition" : "Unfallhergang\n\nID: 2.16.840.1.113883.2.6.60.9.2.5148--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.HelmPat",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.HelmPat",
      "short" : "Helm getragen (5149)",
      "definition" : "Helm Patient\nHat der/die Verunfallte zum Zeitpunkt des Unfalls einen Helm getragen?\n\nID: 2.16.840.1.113883.2.6.60.9.2.5149--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Penetrierend",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Penetrierend",
      "short" : "Penetrierende Verletzung (5150)",
      "definition" : "Werteliste, ob und ggf. wo penetrierende Verletzungen vorliegen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5150--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Instabil",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Instabil",
      "short" : "Instabile Verletzung (5151)",
      "definition" : "Werteliste, ob und ggf. wo instabile Verletzungen vorliegen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5151--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.SensomotorDefizit",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.SensomotorDefizit",
      "short" : "Sensomotorisches Defizit (5152)",
      "definition" : "Werteliste, ob und ggf. wo sensomotorische Defizite vorliegen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5152--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Amputation",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Amputation",
      "short" : "Amputation (5153)",
      "definition" : "Werteliste, ob und ggf. wo Amputationsverletzungen vorliegen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5153--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallhergang2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallhergang2",
      "short" : "Unfallart (Zusatz) (5154)",
      "definition" : "Werteliste zum Unfallhergang\n\nID: 2.16.840.1.113883.2.6.60.9.2.5154--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.VerletzungenSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.VerletzungenSonstige",
      "short" : "Sonstige Verletzung (5155)",
      "definition" : "Text, Zeichenlimit 200\nRaum zur Erfassung einer bei den strukturierten Verletzungen nicht wählbaren \"sonstigen\" Verletzung\n\nID: 2.16.840.1.113883.2.6.60.9.2.5155--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.GewaltSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.GewaltSonstige",
      "short" : "Sonstige Gewalteinwirkung (5156)",
      "definition" : "Text, Zeichenlimit 200\nRaum zur Erfassung einer bei den strukturierten Verletzungen nicht wählbaren \"sonstigen\" Gewalteinwirkung\n\nID: 2.16.840.1.113883.2.6.60.9.2.5156--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Scores",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Scores",
      "short" : "Scores (5157)",
      "definition" : "Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt..\nPflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport, eine Hilfeleistung, eine Unterstützung eines anderen Rettungsmittels oder um eine Verlegung mit physisch anwesendem Notarzt handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5157--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Scores.NACAScore",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Scores.NACAScore",
      "short" : "NACA-Score (5158)",
      "definition" : "Subjektive Einschätzung der Schwere der Erkrankung oder Verletzung durch das rettungsdienstliche Personal. Es gilt die jeweils schlimmste Ausprägung im Einsatzverlauf.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5158--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Scores.MNACAScore",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Scores.MNACAScore",
      "short" : "M-NACA-Score (berechnet) (5159)",
      "definition" : "M-NACAScore\nObjektivierung des NACA Scores.\nSoll aus dokumentierten Feldern berechnet werden!\n\nID: 2.16.840.1.113883.2.6.60.9.2.5159--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen",
      "short" : "Rettungsdienstliche Maßnahmen (5160)",
      "definition" : "Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.\nPflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5160--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Airway",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Airway",
      "short" : "Atemwegsmaßnahmen (5161)",
      "definition" : "Airway Maßnahmen\nbei vorbestehendem Tracheostoma ohne eigene Maßnahmen soll \"keine Maßnahmen durchgeführt\" codiert werden\n\nID: 2.16.840.1.113883.2.6.60.9.2.5161--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Atemunterst",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Atemunterst",
      "short" : "Atemunterstützung und Beatmung (5162)",
      "definition" : "Atemunterstützung - Beatmung\n\nID: 2.16.840.1.113883.2.6.60.9.2.5162--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.CirculationZugang",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.CirculationZugang",
      "short" : "Gefäßzugang (5163)",
      "definition" : "Medikamentenzugang\n\nID: 2.16.840.1.113883.2.6.60.9.2.5163--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.SpezMassn",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.SpezMassn",
      "short" : "Spezielle Maßnahmen (5164)",
      "definition" : "Spezielle Maßnahmen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5164--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.EKG12Kanal",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.EKG12Kanal",
      "short" : "12-Kanal-EKG (5165)",
      "definition" : "Dokumentation eines 12-Kanal-EKGs\nPflicht bei dokumentiertem ACS, STEMI oder Thoraxschmerz unklarer Genese\n\nID: 2.16.840.1.113883.2.6.60.9.2.5165--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Medizintechnik",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Medizintechnik",
      "short" : "Medizintechnik (5166)",
      "definition" : "Medizintechnik\n\nID: 2.16.840.1.113883.2.6.60.9.2.5166--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.LagTrans",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.LagTrans",
      "short" : "Lagerung und Rettungstechnik (5167)",
      "definition" : "Lagerungs- und Rettungstechnik\nMit HWS-Immobilisation ist nicht nur die Anlage einer Cervicalstütze gemeint, sondern auch andere Methoden der Immobilisation wie z.B. Headblocks.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5167--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DurchfHeilkundlMassn",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DurchfHeilkundlMassn",
      "short" : "Eigenverantwortliche heilkundliche Maßnahmen (5168)",
      "definition" : "Durchführung heilkundlicher Maßnahmen\nHiermit sind durchgeführte heilkundliche Maßnahmen durch Notfallsanitäter gemeint\n\nID: 2.16.840.1.113883.2.6.60.9.2.5168--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Behandlungspfad",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Behandlungspfad",
      "short" : "Behandlungspfad (5169)",
      "definition" : "Hier soll dokumentiert werden, welcher Behandlungspfad genutzt wurde (sinngleich Standardarbeitsanweisungen, Algorithmen, Handlungsempfehlungen etc. nach örtlicher Vorgabe)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5169--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Airway2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Airway2",
      "short" : "Atemwegsmaßnahmen (Detail) (5170)",
      "definition" : "Werteliste zu erweiterten Airway-Massnahmen (in Ergänzung zu Feld Airway)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5170--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.EndotrachealGroesse",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.EndotrachealGroesse",
      "short" : "Tubusgröße (5171)",
      "definition" : "Zahl, in mm, Format nn.n\nGröße des Endotrachealtubus, falls dieser zur Anwendung kam (bei mehreren Intubationsversuchen wird der Tubus, der zur Beatmung endotracheal verblieb, genommen)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5171--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.SauerstoffgabeLiterMin",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.SauerstoffgabeLiterMin",
      "short" : "Sauerstoff (l/min) (5172)",
      "definition" : "Zahl, in Liter, Format nn.n\nApplizierte Menge Sauerstoff in Litern/Minute, falls dieser zur Anwendung kam\n\nID: 2.16.840.1.113883.2.6.60.9.2.5172--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.IntubationVersuchAnzahl",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.IntubationVersuchAnzahl",
      "short" : "Anzahl Intubationsversuche (5173)",
      "definition" : "Zahl, Format nn\nAnzahl Intubationsversuche, falls intubiert wurde\n\nID: 2.16.840.1.113883.2.6.60.9.2.5173--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.CirculationZugang2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.CirculationZugang2",
      "short" : "Vorhandene Zugänge (5174)",
      "definition" : "Werteliste der bereits liegenden Zugänge\n\nID: 2.16.840.1.113883.2.6.60.9.2.5174--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag",
      "short" : "Einzelner Gefäßzugang (5283)",
      "definition" : "Ein einzelner Gefäßzugang mit Art, Ort, Seite, Größe und Anzahl. Die Gruppe wird je Zugang wiederholt.\nDie Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt die Angaben zum Gefäßzugang als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5283--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangArt",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangArt",
      "short" : "Art Gefäßzugang (5175)",
      "definition" : "Werteliste der vom Dokumentierenden bzw. in seiner Verantwortung gelegten Gefäß-Zugänge\n\nID: 2.16.840.1.113883.2.6.60.9.2.5175--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangArtSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangArtSonstige",
      "short" : "Art Gefäßzugang, sonstige (5176)",
      "definition" : "Text, Zeichenlimit 50\nName eines in der Werteliste nicht aufgeführten, vom Dokumentierenden bzw. in seiner Verantwortung gelegten Gefäß- Zuganges\n\nID: 2.16.840.1.113883.2.6.60.9.2.5176--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangOrt",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangOrt",
      "short" : "Ort Gefäßzugang (5177)",
      "definition" : "Werteliste der Orte, an denen die vom Dokumentierenden bzw. in seiner Verantwortung gelegten Gefäß-Zugänge in den Patienten eingebracht wurden\n\nID: 2.16.840.1.113883.2.6.60.9.2.5177--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangOrtSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangOrtSonstige",
      "short" : "Ort Gefäßzugang, sonstiger (5178)",
      "definition" : "Text, Zeichenlimit 50\nName eines Ortes, der in der Liste der Gefäß-Zugangs-Lokalisation nicht aufgeführt wird, an dem vom Dokumentierenden bzw. in seiner Verantwortung ein Gefäß-Zugänge gelegt wurde\n\nID: 2.16.840.1.113883.2.6.60.9.2.5178--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangSeite",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangSeite",
      "short" : "Seite Gefäßzugang (5179)",
      "definition" : "Körperseite an der der Zugang eingebracht wurde bei unpaariger Zugangsoption (z.B. Kopf) wird 03 gewählt\n\nID: 2.16.840.1.113883.2.6.60.9.2.5179--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangGroesse",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangGroesse",
      "short" : "Größe Gefäßzugang (5180)",
      "definition" : "Größe des dokumentierten Zuganges\n\nID: 2.16.840.1.113883.2.6.60.9.2.5180--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangGroesseSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangGroesseSonstige",
      "short" : "Größe Gefäßzugang, sonstige (5181)",
      "definition" : "Text, Zeichenlimit: 50, Einheit: G (Durchmesser)\nGröße des dokumentierten Zuganges falls in der Liste ZugangGröße nicht aufgeführt\n\nID: 2.16.840.1.113883.2.6.60.9.2.5181--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangAnzahl",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangAnzahl",
      "short" : "Anzahl Gefäßzugänge (5182)",
      "definition" : "Zahl, Format nn\nAnzahl vom Dokumentierenden gelegte Zugänge insgesamt\n\nID: 2.16.840.1.113883.2.6.60.9.2.5182--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.ZugangErschwert",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.ZugangErschwert",
      "short" : "Zugang erschwert (5183)",
      "definition" : "Werteliste zum erschwerten endotrachealzugang\n\nID: 2.16.840.1.113883.2.6.60.9.2.5183--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Beatmung",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Beatmung",
      "short" : "Beatmungsform (5184)",
      "definition" : "Werteliste zur Art der Beatmung\n\nID: 2.16.840.1.113883.2.6.60.9.2.5184--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungFiO2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungFiO2",
      "short" : "FiO₂ maximal (5185)",
      "definition" : "Zahl\nmaximale O2-Konzentration bei Beatmung während des Einsatzes\n\nID: 2.16.840.1.113883.2.6.60.9.2.5185--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "decimal"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungAF",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungAF",
      "short" : "Beatmungsfrequenz maximal (5186)",
      "definition" : "Zahl\nMaximale Atemfrequenz bei Beatmung (assistiert oder kontrolliert) während des Einsatzes\n\nID: 2.16.840.1.113883.2.6.60.9.2.5186--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungAMV",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungAMV",
      "short" : "Atemminutenvolumen maximal (5187)",
      "definition" : "Zahl, L/Min\nMaximales Atemminutenvolumen bei Beatmung während des Einsatzes\n\nID: 2.16.840.1.113883.2.6.60.9.2.5187--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungPEEP",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungPEEP",
      "short" : "PEEP maximal (5188)",
      "definition" : "Zahl, mBar\nMaximaler PEEP bei Beatmung während des Einsatzes\n\nID: 2.16.840.1.113883.2.6.60.9.2.5188--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungPmax",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungPmax",
      "short" : "Spitzendruck maximal (5189)",
      "definition" : "Zahl, mBar\nMaximaler Spitzendruck bei Beatmung während des Einsatzes\n\nID: 2.16.840.1.113883.2.6.60.9.2.5189--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiArtGeraet",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiArtGeraet",
      "short" : "Art des Defibrillators (5190)",
      "definition" : "Werteliste für die Art der eingesetzten Defibrillatoren\n\nID: 2.16.840.1.113883.2.6.60.9.2.5190--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiSchockZ1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiSchockZ1",
      "short" : "Zeitpunkt erster Schock (5191)",
      "definition" : "Angabe von Datum und Uhrzeit\nZeitpunkt der ersten Schockapplikation\n\nID: 2.16.840.1.113883.2.6.60.9.2.5191--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiSchockAnzahl",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiSchockAnzahl",
      "short" : "Anzahl Schocks (5192)",
      "definition" : "Zahl, Format nn\nAnzahl der abgegebenen Schocks (Kardioversion plus Defibrillation)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5192--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiSchockEnergie",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiSchockEnergie",
      "short" : "Energie maximal (5193)",
      "definition" : "Zahl, Format nnn\nMaximale Energie der abgegebenen Schocks\n\nID: 2.16.840.1.113883.2.6.60.9.2.5193--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenWeitere",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenWeitere",
      "short" : "Weitere Maßnahmen (5194)",
      "definition" : "Weitere durchgeführte Maßnahmen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5194--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenLagerungSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenLagerungSonstige",
      "short" : "Lagerung, sonstige (5195)",
      "definition" : "Text, Zeichenlimit 200\nLagerungsmethoden bzw. eingesetzte Lagerungshilfsmitteln\n\nID: 2.16.840.1.113883.2.6.60.9.2.5195--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenSpritzenpumpenAnzahl",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenSpritzenpumpenAnzahl",
      "short" : "Anzahl Spritzenpumpen (5196)",
      "definition" : "Zahl, Format nn\nAnzahl eingesetzter Spritzenpumpen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5196--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenSonstige",
      "short" : "Sonstige Maßnahmen (5197)",
      "definition" : "Text, Zeichenlimit 200\nWeitere eingesetzte Massnahmen, die in den Wertelsiten und Feldern im Massnahmen-Kapitel nicht vorgesehen sind.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5197--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DurchfHeilkundlMassnText",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DurchfHeilkundlMassnText",
      "short" : "Heilkundliche Maßnahmen (Freitext) (5198)",
      "definition" : "Text, Zeichenlimit 200\nMedikation, die im Rahmen der Durchführung heilkundlicher Maßnahmen vom Rettungsdienst ohne Arzt gegeben wurde\n\nID: 2.16.840.1.113883.2.6.60.9.2.5198--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie",
      "short" : "Medikamentöse Therapie (5199)",
      "definition" : "Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.\nPflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5199--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.MedikamentengabeEintrag",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.MedikamentengabeEintrag",
      "short" : "Einzelne Medikamentengabe (5281)",
      "definition" : "Eine einzelne Medikamentengabe: das Medikament mit Applikationsweg und die zugehörige Dosis. Die Gruppe wird je Medikament wiederholt.\nDie Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt Medikamente und Dosis als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt. Im MIND-Export bleiben die Felder flach.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5281--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.MedikamentengabeEintrag.Medikamentengabe",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.MedikamentengabeEintrag.Medikamentengabe",
      "short" : "Medikamente (5200)",
      "definition" : "Medikamentencodes für Art des Medikaments und Applikationsweg\nNur einsatzrelevante Medikamente dokumentieren.\nAuch eine Vorbehandlung durch Andere soll dokumentiert werden, da diese für verschiedene Indikatoren relevant sein kann (für jede Medikamenten-Gruppe separat dokumentierbar).\nDauermedikation und Verabreichung durch Andere (Hausarzt, andere Rettungsmittel etc.): nn97xx\n\nID: 2.16.840.1.113883.2.6.60.9.2.5200--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.MedikamentengabeEintrag.MedikamentengabeDosis",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.MedikamentengabeEintrag.MedikamentengabeDosis",
      "short" : "Dosis (5202)",
      "definition" : "Text, Zeichenlimit 20\nDosis der Medikamentengabe inklusive Einheit\n\nID: 2.16.840.1.113883.2.6.60.9.2.5202--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.InfusionsgabeEintrag",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.InfusionsgabeEintrag",
      "short" : "Einzelne Infusionsgabe (5282)",
      "definition" : "Eine einzelne Infusionsgabe: die Infusion mit Applikationsweg und die zugehörige Menge. Die Gruppe wird je Infusion wiederholt.\nDie Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt Infusionen und Infusionsmenge als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt. Im MIND-Export bleiben die Felder flach.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5282--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.InfusionsgabeEintrag.Infusionsgabe",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.InfusionsgabeEintrag.Infusionsgabe",
      "short" : "Infusionen (5201)",
      "definition" : "Medikamentencodes für Art der Infusion und Applikationsweg\nNur einsatzrelevante Medikamente dokumentieren Dauermedikation und Verabreichung durch Andere (Hausarzt, andere Rettungsmittel etc.): nn97xx\n\nID: 2.16.840.1.113883.2.6.60.9.2.5201--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.InfusionsgabeEintrag.InfusionsgabeMenge",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.InfusionsgabeEintrag.InfusionsgabeMenge",
      "short" : "Infusionsmenge (5203)",
      "definition" : "Text, Zeichenlimit 20\nMenge der Infusionsgabe in ml\n\nID: 2.16.840.1.113883.2.6.60.9.2.5203--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.Lysetherapie",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.Lysetherapie",
      "short" : "Lysetherapie (5204)",
      "definition" : "Werteliste\n\nID: 2.16.840.1.113883.2.6.60.9.2.5204--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.LysetherapieBeginn",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.LysetherapieBeginn",
      "short" : "Beginn Lysetherapie (5205)",
      "definition" : "Angabe von Datum und Uhrzeit\nDatum und Uhrzeit - wenn Lysetherapiebeginn nicht bekannt leer\n\nID: 2.16.840.1.113883.2.6.60.9.2.5205--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT",
      "short" : "Abschlussbefunde bei Transport (5206)",
      "definition" : "Abschlussbefunde bei Transport\nPflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat. Sofern der dokumentierende NA den Transport nicht begleitet, müssen die Befunde zum Zeitpunkt der Übergabe an das andere Rettungsmittel dokumentiert werden (d.h. für Feld OrtPatUeberg i.d.R. 15 = Einsatzstelle).\nPflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5206--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Bewusstsein2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Bewusstsein2",
      "short" : "Bewusstseinslage (5207)",
      "definition" : "Bewusstseinslage\n\nID: 2.16.840.1.113883.2.6.60.9.2.5207--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.GlasgowComaScale2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.GlasgowComaScale2",
      "short" : "GCS (5208)",
      "definition" : "Glasgow Coma Scale Bei Seitendifferenz bessere Seite. Wertebereich: 3 bis 15\n\nID: 2.16.840.1.113883.2.6.60.9.2.5208--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.NeurologischeAuffaelligkeiten2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.NeurologischeAuffaelligkeiten2",
      "short" : "Neurologische Auffälligkeiten (5209)",
      "definition" : "Neurologische Auffälligkeiten sNIHSS-EMS Items und BEFAST werden abgebildet. die Dokumentation von Schweregraden und der Körperseite ist im MIND nicht vorgesehen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5209--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.SystolischerBlutdruck2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.SystolischerBlutdruck2",
      "short" : "Blutdruck systolisch (5210)",
      "definition" : "Systolischer Blutdruck; Messwert in mmHg Bedeutet RR-Messung durchgeführt, wenn Angabe im Wertebereich oder 999. Wertebereich: 0 bis 300\n\nID: 2.16.840.1.113883.2.6.60.9.2.5210--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.EKGBefund2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.EKGBefund2",
      "short" : "EKG-Befund (5211)",
      "definition" : "EKG-Befund\nSollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).\nFür QS wird EKG als durchgeführt gewertet, wenn Angabe ungleich -1.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5211--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Herzfrequenz2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Herzfrequenz2",
      "short" : "Herzfrequenz (5212)",
      "definition" : "Herzfrequenz; Messwert in /min Vom Monitor abgelesene Herzfrequenz pro Minute (ggf. palpatorisch oder pulsoximetrisch bestimmte Pulsfrequenz, wenn kein EKG abgeleitet wurde). Wertebereich: 0 bis 300\n\nID: 2.16.840.1.113883.2.6.60.9.2.5212--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Atemfrequenz2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Atemfrequenz2",
      "short" : "Atemfrequenz (5213)",
      "definition" : "Atemfrequenz; Messwert in /min Ausgezählte oder vom Monitor abgelesene Atemfrequenz pro Minute. Wertebereich: 0 bis 98\n\nID: 2.16.840.1.113883.2.6.60.9.2.5213--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Sauerstoffsaettigung2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Sauerstoffsaettigung2",
      "short" : "Sauerstoffsättigung (SpO₂) (5214)",
      "definition" : "Sauerstoffsättigung; Messwert in % Dieser Wert wird ggf. unter Sauerstofftherapie gemessen Bedeutet Pulsoxymetrie durchgeführt, wenn Angabe im Wertebereich oder 999. Wertebereich: 0 bis 100\n\nID: 2.16.840.1.113883.2.6.60.9.2.5214--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Schmerzempfinden2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Schmerzempfinden2",
      "short" : "Schmerz (NRS) (5215)",
      "definition" : "Schmerzempfinden nach Numerischer Rating Scala (NRS) Wertebereich: 0 bis 10\n\nID: 2.16.840.1.113883.2.6.60.9.2.5215--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Atmung2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Atmung2",
      "short" : "Atmung (klinisch) (5216)",
      "definition" : "Klinische Befunde Atmung\nSollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5216--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Psyche2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Psyche2",
      "short" : "Psychischer Zustand (5217)",
      "definition" : "Psychischer Zustand\nSollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5217--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Pupillenweite2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Pupillenweite2",
      "short" : "Pupillenweite (5218)",
      "definition" : "Pupillenweite\n\nID: 2.16.840.1.113883.2.6.60.9.2.5218--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Lichtreaktion2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Lichtreaktion2",
      "short" : "Lichtreaktion (5219)",
      "definition" : "Lichtreaktion\n\nID: 2.16.840.1.113883.2.6.60.9.2.5219--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.SoSiTransport",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.SoSiTransport",
      "short" : "Sondersignal bei Transport (5220)",
      "definition" : "Sondersignal bei Transport:\nSondersignalverwendung des transportierenden Rettungsmittels. Bei Patiententransport durch Hubschrauber: 01 = Ja Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat, der durch den dokumentierenden NA begleitet wurde.\nPflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5220--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.OrtPatUeberg",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.OrtPatUeberg",
      "short" : "Übergabeort (5221)",
      "definition" : "Der Ort, an dem der Patient primär übergeben wird. Sollten mehrere Auswahlmöglichkeiten zutreffen, ist die für die Weiterversorgung des jeweiligen Patienten spezifischste anzugeben. Sofern der dokumentierende NA den Transport nicht begleitet, ist i.d.R.\n15 = Einsatzstelle zutreffend.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5221--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ZeitWerte2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ZeitWerte2",
      "short" : "Zeitpunkt Abschlussbefund (5222)",
      "definition" : "Angabe von Datum und Uhrzeit\nZeit zu der begonnen wurde, die die abschließenden Werte des Kapitels AbschließendeMesswerteNeuro erfasst wurden\n\nID: 2.16.840.1.113883.2.6.60.9.2.5222--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.NeurologieVerlauf",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.NeurologieVerlauf",
      "short" : "Neurologischer Verlauf (5223)",
      "definition" : "Abschließende Werte: Werteliste zum Neurologischen Verlauf\n\nID: 2.16.840.1.113883.2.6.60.9.2.5223--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.GCSWert2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.GCSWert2",
      "short" : "GCS-Summe (5224)",
      "definition" : "Zahl\nAbschließende Werte: GCS-Summe\n\nID: 2.16.840.1.113883.2.6.60.9.2.5224--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.NeurologischeAuffaelligkeitenSonstige2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.NeurologischeAuffaelligkeitenSonstige2",
      "short" : "Sonstige neurologische Auffälligkeiten (5225)",
      "definition" : "Text, Zeichenlimit 200\nAbschließende Werte: Text für sonstige neurologische Auffälligkeiten, die im strukturierten Bereich nicht erfasst werden können.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5225--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungArmRechts2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungArmRechts2",
      "short" : "Kraft Arm rechts (5226)",
      "definition" : "Abschließende Werte: GCS-Stadium für Beste motorische Reaktion am rechten Arm\n\nID: 2.16.840.1.113883.2.6.60.9.2.5226--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungArmLinks2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungArmLinks2",
      "short" : "Kraft Arm links (5227)",
      "definition" : "Abschließende Werte: GCS-Stadium für Beste motorische Reaktion am linken Arm\n\nID: 2.16.840.1.113883.2.6.60.9.2.5227--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungBeinRechts2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungBeinRechts2",
      "short" : "Kraft Bein rechts (5228)",
      "definition" : "Abschließende Werte: GCS-Stadium für Beste motorische Reaktion am rechten Bein\n\nID: 2.16.840.1.113883.2.6.60.9.2.5228--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungBeinLinks2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungBeinLinks2",
      "short" : "Kraft Bein links (5229)",
      "definition" : "Abschließende Werte: GCS-Stadium für Beste motorische Reaktion am linken Bein\n\nID: 2.16.840.1.113883.2.6.60.9.2.5229--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.PupillenweiteRechts2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.PupillenweiteRechts2",
      "short" : "Pupillenweite rechts (5230)",
      "definition" : "Abschließende Werte: Beurteilung der Pupillenweite rechts\n\nID: 2.16.840.1.113883.2.6.60.9.2.5230--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.PupillenweiteLinks2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.PupillenweiteLinks2",
      "short" : "Pupillenweite links (5231)",
      "definition" : "Abschließende Werte: Beurteilung der Pupillenweite links\n\nID: 2.16.840.1.113883.2.6.60.9.2.5231--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.LichtreaktionRechts2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.LichtreaktionRechts2",
      "short" : "Lichtreaktion rechts (5232)",
      "definition" : "Abschließende Werte: Beurteilung der Lichtreaktion rechts\n\nID: 2.16.840.1.113883.2.6.60.9.2.5232--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.LichtreaktionLinks2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.LichtreaktionLinks2",
      "short" : "Lichtreaktion links (5233)",
      "definition" : "Abschließende Werte: Beurteilung der Lichtreaktion links\n\nID: 2.16.840.1.113883.2.6.60.9.2.5233--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.DiastolischerBlutdruck2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.DiastolischerBlutdruck2",
      "short" : "Blutdruck diastolisch (5234)",
      "definition" : "Zahl Abschließende Werte: Diastolischer Blutdruck Wertebereich: 0 bis 250\n\nID: 2.16.840.1.113883.2.6.60.9.2.5234--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.SauerstoffsaettigungRaumluft2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.SauerstoffsaettigungRaumluft2",
      "short" : "SpO₂ bei Raumluft gemessen (5235)",
      "definition" : "Abschließende Werte: wurde die Sättigung unter Raumluft gemessen?\n\nID: 2.16.840.1.113883.2.6.60.9.2.5235--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.HerzfrequenzRhythmisch2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.HerzfrequenzRhythmisch2",
      "short" : "Herzaktion rhythmisch (5236)",
      "definition" : "Abschließende Werte: waren die Herzraktionen rhythmisch?\n\nID: 2.16.840.1.113883.2.6.60.9.2.5236--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.OrtPatUebergSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.OrtPatUebergSonstige",
      "short" : "Übergabeort, sonstiger (5237)",
      "definition" : "Text, Zeichenlimit 200\nAbschließende Werte: wo fand die Patientenübergabe statt?\n\nID: 2.16.840.1.113883.2.6.60.9.2.5237--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.UebergVerzoegert",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.UebergVerzoegert",
      "short" : "Übergabe verzögert (5238)",
      "definition" : "Abschließende Werte: wurde die Patientenübergabe verzögert?\n\nID: 2.16.840.1.113883.2.6.60.9.2.5238--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.UebergName",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.UebergName",
      "short" : "Übernehmende Person (5239)",
      "definition" : "Text, Zeichenlimit 75\nAbschließende Werte: Klarname der Person, an die die Patientin/der Patient übergeben wurde\n\nID: 2.16.840.1.113883.2.6.60.9.2.5239--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Bemerkungen",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Bemerkungen",
      "short" : "Bemerkungen (5240)",
      "definition" : "Langtext, Zeichenlimit 2000\nAbschließende Werte: Bemerkungen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5240--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "markdown"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBTAV",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBTAV",
      "short" : "Abschlussbefunde bei Transport und ambulanter Versorgung (5241)",
      "definition" : "Abschlussbefunde bei Transport und ambulanter Versorgung\nPflicht für NA- und RD-Protokolle, wenn die Diagnose Hypoglykämie gestellt wurde oder wenn eine Atemwegssicherung oder eine maschinelle invasive Beatmung (unterstützt oder kontrolliert) stattgefunden hat\n\nID: 2.16.840.1.113883.2.6.60.9.2.5241--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBTAV.Blutzuckerwert2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBTAV.Blutzuckerwert2",
      "short" : "Blutzucker (letzter Wert) (5242)",
      "definition" : "Blutzucker; Messwert in mg/dl bzw. mmol/l Bedeutet Blutzuckermessung durchgeführt, wenn Angabe im Wertebereich, 997, 998 oder 999 Wertebereich: 0 bis 900 bei Einheit mg/dl Wertebereich: 0.0 bis 50.0 bei Einheit mmol/l\n\nID: 2.16.840.1.113883.2.6.60.9.2.5242--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBTAV.EtCO2Wert2",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBTAV.EtCO2Wert2",
      "short" : "etCO₂ (letzter Wert) (5243)",
      "definition" : "etCO2 Wert (zuletzt unter Beatmung in mmHg gemessen): Bedeutet Kapnometrie durchgeführt, wenn Angabe im Wertebereich oder 999. Pflicht wenn Atemwegssicherung oder maschinelle invasive Beatmung (unterstützt oder kontrolliert) dokumentiert. Wertebereich: 0 bis 120\n\nID: 2.16.840.1.113883.2.6.60.9.2.5243--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik",
      "short" : "Zielklinik (5244)",
      "definition" : "Pflicht für NA-Protokolle, wenn es sich bei dem dokumentierenden Rettungsmittel um ein bodengebundenes notarztbesetztes Rettungsmittel handelt, ein Patiententransport stattfindet und der Notarzt den Transport begleitet oder der RTW den Transport ohne ärztliche Begleitung durchführt.\nPflicht für NA-Protokolle, wenn es sich bei dem dokumentierenden Rettungsmittel um ein luftgebundenes notarztbesetztes Rettungsmittel handelt, ein Patiententransport stattfindet und der Notarzt den Transport begleitet oder der RTW den Transport ohne ärztliche Begleitung durchführt.\nPflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird\n\nID: 2.16.840.1.113883.2.6.60.9.2.5244--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.NummerZK",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.NummerZK",
      "short" : "Kennung Zielklinik (5245)",
      "definition" : "Kennung der Zielklinik Standortnummer nach §293 Absatz 6 SGB V aus dem bundesweiten Verzeichnis der Standorte der nach § 108 SGB V zugelassenen Krankenhäuser und ihrer Ambulanzen. Falls nur die Standort-ID bekannt ist (= erste 6 Stellen der Standortnummer) ist diese nach der 6. Stelle mit \"0\" (Null) auf 9 Stellen aufzufüllen: Standortnummer (9-stellig: 77nnnnnnn) oder Standort-ID (6-stellig: 77nnnn000) der Zielklinik. Einmalige Anlage aller regelhaft angefahrenen/angeflogenen Krankenhäuser der Akutversorgung in Stammdatenbank erforderlich. Für Einrichtungen ohne Standortnummer müssen auf örtlicher Ebene alternative Definitionen getroffen werden. 000001001-000009990 = ID aus Krankenhausverzeichnis (Transportziele) für die Datenlieferung an die SQR-BW 770000000-779999999 = Standortnummer\n\nID: 2.16.840.1.113883.2.6.60.9.2.5245--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.AnmeldungPatient",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.AnmeldungPatient",
      "short" : "Voranmeldung erfolgt (5246)",
      "definition" : "Wurde der Patient in der Zielklinik angemeldet?; Muss bei Patiententransport angegeben werden, auch wenn die Anmeldung durch die Leitstelle erfolgt. Patientenanmeldung durch Fahrzeugbesatzung oder Leitstellenpersonal. Mindestens einmal pro Patient erforderlich. Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat, der durch den dokumentierenden NA begleitet wurde. Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5246--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.AnmeldungWo",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.AnmeldungWo",
      "short" : "Voranmeldung bei Ressource (5247)",
      "definition" : "Werteliste zur speziellen Ressource des Krankenhauses, die eine spezifische Voranmeldung erfordert\n\nID: 2.16.840.1.113883.2.6.60.9.2.5247--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.AnmeldungWoSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.AnmeldungWoSonstige",
      "short" : "Voranmeldung, sonstige Ressource (5248)",
      "definition" : "Text, Zeichenlimit 200\nSpeziellen Ressource des Krankenhauses, die eine spezifische Voranmeldung erfordert aber in der zugehörigen Liste nicht aufgeführt ist\n\nID: 2.16.840.1.113883.2.6.60.9.2.5248--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.Transportziel",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.Transportziel",
      "short" : "Transportziel (Freitext) (5249)",
      "definition" : "Text, Zeichenlimit 200\nName des Transportziels, ggf. mit Adresse\n\nID: 2.16.840.1.113883.2.6.60.9.2.5249--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinsatzBesonderheiten",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinsatzBesonderheiten",
      "short" : "Einsatzbesonderheiten (5250)",
      "definition" : "Kapitel Einsatzbesonderheiten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5250--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinsatzBesonderheiten.Einsatzbesonderheiten",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinsatzBesonderheiten.Einsatzbesonderheiten",
      "short" : "Einsatzbesonderheiten (5251)",
      "definition" : "Einsatzbesonderheiten Abweichung von medizinischen Standards, Abweichung vom Zeitablauf, erhöhter Aufwand. Ablehnung indizierter Maßnahmen (z.B. Diagnostik, Therapie) durch Patienten: 02. Transportverweigerung ist im Feld KeinTranspMitPat zu dokumentieren (04 = Patient lehnt Transport ab). Pflicht, außer für Dienstfahrten und Pauseneinsätze\n\nID: 2.16.840.1.113883.2.6.60.9.2.5251--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinsatzBesonderheiten.PreEmergencyStatus",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.EinsatzBesonderheiten.PreEmergencyStatus",
      "short" : "Zustand vor dem Notfall (5252)",
      "definition" : "Schwere der Vorerkrankungen, Zustand vor Eintritt des Notfalls.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5252--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Reanimation",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Reanimation",
      "short" : "Reanimation (5253)",
      "definition" : "Pflicht für NA-Protokolle, wenn die Diagnose Herz-Kreislauf-Stillstand, ein SIDS, eine primäre Todesfeststellung (ohne CPR) oder \"Patient im Einsatzverlauf verstorben\" dokumentiert wurde.\nPflicht für RD-Protokolle, wenn die Diagnose Herz-Kreislauf-Stillstand dokumentiert wurde, oder bei einer Todesfeststellung bzw. einer Dokumentation des Todes im Einsatzverlauf, aber nur wenn eine Notfallrettung ohne erkennbare primäre NA-Beteiligung vorliegt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5253--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Reanimation.Reanimationssituation",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.Reanimation.Reanimationssituation",
      "short" : "Reanimationssituation (5254)",
      "definition" : "Wurde eine Reanimation durchgeführt?\nEine begonnene Reanimation ist mit 01 oder 02 oder 03 zu dokumentieren.\nBei primärer Todesfeststellung (ohne CPR) ist nur \"Reanimation nicht durchgeführt...\" zulässig.\nOhne Patientenkontakt ist nur \"keine Reanimationssituation (kein Tod/kein Kreislaufstillstand)\" zulässig.\nBei Diagnose Herz-Kreislauf-Stillstand oder SIDS bzw. bei Dokumentation \"Patient im Einsatzverlauf verstorben\" ist \"keine Reanimationssituation (kein Tod/kein Kreislaufstillstand)\" unzulässig.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5254--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails",
      "short" : "Reanimation im Detail (5255)",
      "definition" : "Pflicht für NA-Protokolle, wenn dokumentierendes Rettungsmittel Reanimation durchgeführt hat.\nPflicht für RD-Protokolle, wenn dokumentierendes Rettungsmittel Reanimation durchgeführt hat und eine Notfallrettung ohne erkennbare NA-Beteiligung bzw. -Nachforderung vorliegt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5255--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.Reanimationstechnik",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.Reanimationstechnik",
      "short" : "Reanimationstechnik (5256)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.9.2.5256--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.URKRSTST",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.URKRSTST",
      "short" : "Vermutete Ursache Kreislaufstillstand (5257)",
      "definition" : "Vermutete Ursache des Kreislaufstillstandes\nDie internationalen Vorgaben des Utstein-Style Protokolls unterscheiden die Ursachen eines Kreislaufstillstandes in mehreren Sektionen. Gefragt ist die aus Sicht des Notarztes vermutliche Ursache.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5257--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.SPORT",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.SPORT",
      "short" : "Zusammenhang mit Sport (5258)",
      "definition" : "Zusammenhang mit sportlicher Aktivität:\nBesteht ein Zusammenhang des Kreislaufstillstandes mit sportlicher Aktivität?\n\nID: 2.16.840.1.113883.2.6.60.9.2.5258--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZEOFR",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZEOFR",
      "short" : "Eintreffen First Responder (5259)",
      "definition" : "Zeitstempel Eintreffen First Responder Angabe von Datum und Uhrzeit\nEintreffzeit eines First Responders als \"Vorausversorger\" neben dem regulären Rettungsdienst am Einsatzort.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5259--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZCKB",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZCKB",
      "short" : "Kollaps beobachtet durch (5260)",
      "definition" : "Person Kollaps beobachtet\nWer hat den Kollaps beobachtet? Ersthelfer entspricht dem nichtmedizinischen Personal bzw. Laien.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5260--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZCHDM",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZCHDM",
      "short" : "Herzdruckmassage begonnen durch (5261)",
      "definition" : "Person Herzdruckmassage begonnen\nWer hat mit der Herzdruckmassage begonnen bzw. den Beginn angeordnet? (Es ist die jeweils am höchsten qualifizierte anwesende Person zu dokumentieren)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5261--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZCDEFI",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZCDEFI",
      "short" : "Erste Defibrillation durch (5262)",
      "definition" : "Person Defibrillation durchgeführt\nWer hat die erste Defibrillation durchgeführt bzw. angeordnet? (Es ist die jeweils am höchsten qualifizierte anwesende Person zu kodieren.)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5262--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZHDM",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZHDM",
      "short" : "Beginn Herzdruckmassage (5263)",
      "definition" : "Zeitpunkt Beginn Herzdruckmassage; Angabe von Datum und Uhrzeit\nErster Zeitpunkt, zu dem mit der Herzdruckmassage begonnen wurde, ggf. schätzen.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5263--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZDEFI1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZDEFI1",
      "short" : "Zeitpunkt erste Defibrillation (5264)",
      "definition" : "Zeitpunkt erste Defibrillation; Angabe von Datum und Uhrzeit\nZeitpunkt der ersten Defibrillation.\nPflicht für NA-Protokolle, wenn eine Defibrillation durch den KTW, RTW oder NA dokumentiert wurde Pflicht für RD-Protokolle, wenn eine Defibrillation durch den KTW oder RTW dokumentiert wurde und eine Notfallrettung ohne erkennbare NA-Beteiligung bzw. -Nachforderung vorliegt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5264--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZROSC1",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZROSC1",
      "short" : "Zeitpunkt erster ROSC (5265)",
      "definition" : "Zeitpunkt 1. ROSC; Angabe von Datum und Uhrzeit\nBei Wiedereintritt eines Eigenkreislaufs (ROSC) ist die Zeit zu notieren. Ab diesem Zeitpunkt hat der Patient einen eigenen Kreislauf mit einem messbaren Puls. Auch wenn dieser wieder zusammenbricht.\nROSC = return of spontaneous circulation (Spontankreislauf)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5265--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ROSC",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ROSC",
      "short" : "ROSC erreicht (5266)",
      "definition" : "Erreichen eines Spontankreislaufs\nKonnte durch die Reanimationsmaßnahmen jemals ein spontaner Kreislauf > 20 Sekunden etabliert werden?\nWenn laut Feld KHAUF \"Krankenhausaufnahme mit ROSC\", dann in Feld ROSC nur \"jemals ROSC\" zulässig.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5266--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.KHAUF",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.KHAUF",
      "short" : "Zustand bei Klinikaufnahme (5267)",
      "definition" : "Patientenzustand bei Krankenhausaufnahme\nZustand bei Übergabe an die Zielklinik.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5267--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZTOD",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZTOD",
      "short" : "Ende der Reanimationsmaßnahmen (5268)",
      "definition" : "Zeitpunkt TOD; Angabe von Datum und Uhrzeit\nBeendigungszeitpunkt der Reanimationsmaßnahmen.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5268--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationJa",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationJa",
      "short" : "Reanimationsverlauf (5269)",
      "definition" : "Werteliste ob und mit welchem Erfolg eine Reanimation erfolgte\n\nID: 2.16.840.1.113883.2.6.60.9.2.5269--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationFeedback",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationFeedback",
      "short" : "Feedbacksystem eingesetzt (5270)",
      "definition" : "Ja = Ein Feedbacksystem wurde eingesetzt, Nein = Es wurde kein Feedbacksystem eingesetzt, Leer = wie Nein\n\nID: 2.16.840.1.113883.2.6.60.9.2.5270--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationTelefon",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationTelefon",
      "short" : "Telefonreanimation (5271)",
      "definition" : "Ja = Telefonreanimation wurde eingesetzt, Nein = Telefonreanimation wurde nicht eingesetzt, Leer = wie Nein\n\nID: 2.16.840.1.113883.2.6.60.9.2.5271--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationNein",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationNein",
      "short" : "Grund keine Reanimation (5272)",
      "definition" : "Werteliste, warum eine Reanimation bei reaktionslosem Patienten nicht eingesetzt wurde\n\nID: 2.16.840.1.113883.2.6.60.9.2.5272--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationNeinSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationNeinSonstige",
      "short" : "Grund keine Reanimation, sonstiger (5273)",
      "definition" : "Text, Zeichenlimit 200\nText warum eine Reanimation bei reaktionslosem Patienten nicht eingesetzt wurde, wenn Wert in zugehöriger Werteliste nicht enthalten ist\n\nID: 2.16.840.1.113883.2.6.60.9.2.5273--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.UrsacheSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.UrsacheSonstige",
      "short" : "Ursache, sonstige (5274)",
      "definition" : "Text, Zeichenlimit 200\nVermutete Ursache des Kreislaufstillstands, wenn in der zugehörigen Werteliste nicht angegeben\n\nID: 2.16.840.1.113883.2.6.60.9.2.5274--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.KollapsBeobachtetSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.KollapsBeobachtetSonstige",
      "short" : "Kollaps beobachtet durch, sonstige (5275)",
      "definition" : "Text, Zeichenlimit 200\nAngabe zur Person, die den Kollaps beobachtet hat, wenn in den zugehörigen Feldern nicht aufgelistet\n\nID: 2.16.840.1.113883.2.6.60.9.2.5275--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.BeginnHDMSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.BeginnHDMSonstige",
      "short" : "Herzdruckmassage begonnen durch, sonstige (5276)",
      "definition" : "Text, Zeichenlimit 200\nAngabe zur Person, die mit der Reanimation begonnen hat, wenn in den zugehörigen Feldern nicht aufgelistet\n\nID: 2.16.840.1.113883.2.6.60.9.2.5276--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ErsteDefiSonstige",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ErsteDefiSonstige",
      "short" : "Erste Defibrillation durch, sonstige (5277)",
      "definition" : "Text, Zeichenlimit 200\nAngabe zur Person, die die erste Defibrillation durchgeführt hat, wenn in den zugehörigen Feldern nicht aufgelistet\n\nID: 2.16.840.1.113883.2.6.60.9.2.5277--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.TodInfo",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.TodInfo",
      "short" : "Todesumstände (5278)",
      "definition" : "Werteliste zu Todeszeitpunkt und Ort des Todes\n\nID: 2.16.840.1.113883.2.6.60.9.2.5278--20260921000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.TodArt",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.TodArt",
      "short" : "Todesart (5279)",
      "definition" : "Werteliste zur Todesart\n\nID: 2.16.840.1.113883.2.6.60.9.2.5279--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.TodZeit",
      "path" : "aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.TodZeit",
      "short" : "Todeszeitpunkt (5280)",
      "definition" : "Angabe von Datum und Uhrzeit\nZeitpunkt des Todes (Festlegung durch Arzt der die ggf. vorläufige oder endgültige Leichenschau macht)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5280--20260921000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    }]
  }
}

```
