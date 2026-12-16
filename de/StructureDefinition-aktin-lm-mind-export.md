# MIND-Export 7.1 (Logisches Modell) - AKTIN Notfalldokumentation v2.0.0

## Logisches Modell: MIND-Export 7.1 (Logisches Modell) 

**Usages:**

* This Logical Model is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-lm-mind-export.json)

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

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-lm-mind-export.csv), [Excel](../StructureDefinition-aktin-lm-mind-export.xlsx) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-lm-mind-export",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-mind-export",
  "version" : "2.0.0",
  "name" : "AKTIN_LM_MIND_Export",
  "title" : "MIND-Export 7.1 (Logisches Modell)",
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
  "description" : "Szenario Präklinische Notfalldokumentation (ART-DECOR-Szenario DIVI-Notfalleinsatzprotokoll und MIND, Transaktionsgruppe 2.16.840.1.113883.2.6.60.9.4.12) mit der Transaktion **MIND-Export** (2.16.840.1.113883.2.6.60.9.4.14) und den 123 Datenelementen der MIND-Sicht aus dem Datensatz **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1** (2.16.840.1.113883.2.6.60.9.1.3), Version 7.1.2 (7.1 R2). Die Elementnamen sind die Feldnamen der Spezifikation. Im Export ist jedes Feld befüllt, deshalb haben alle Elemente die Mindestkardinalität 1. Medikamente und Infusionen stehen in den Untergruppen Einzelne Medikamentengabe und Einzelne Infusionsgabe.",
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
  "type" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-mind-export",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Element",
  "derivation" : "specialization",
  "differential" : {
    "element" : [{
      "id" : "aktin-lm-mind-export",
      "path" : "aktin-lm-mind-export",
      "short" : "MIND-Export 7.1 (Logisches Modell)",
      "definition" : "Szenario Präklinische Notfalldokumentation (ART-DECOR-Szenario DIVI-Notfalleinsatzprotokoll und MIND, Transaktionsgruppe 2.16.840.1.113883.2.6.60.9.4.12) mit der Transaktion **MIND-Export** (2.16.840.1.113883.2.6.60.9.4.14) und den 123 Datenelementen der MIND-Sicht aus dem Datensatz **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1** (2.16.840.1.113883.2.6.60.9.1.3), Version 7.1.2 (7.1 R2). Die Elementnamen sind die Feldnamen der Spezifikation. Im Export ist jedes Feld befüllt, deshalb haben alle Elemente die Mindestkardinalität 1. Medikamente und Infusionen stehen in den Untergruppen Einzelne Medikamentengabe und Einzelne Infusionsgabe."
    },
    {
      "id" : "aktin-lm-mind-export.Strukturdaten",
      "path" : "aktin-lm-mind-export.Strukturdaten",
      "short" : "Strukturdaten (5001)",
      "definition" : "Kapitel Strukturdaten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5001--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Strukturdaten.Protokolltyp",
      "path" : "aktin-lm-mind-export.Strukturdaten.Protokolltyp",
      "short" : "Protokolltyp (NA/RD) (5002)",
      "definition" : "Typ des verwendeten Protokolls: NA für Notarztdokumentation RD für Rettungsdienstdokumentation Sollte in Stammdaten fest dem Rettungsmittel/Personal zugewiesen werden. Beim Wechsel von Dokumentations-Pads zwischen Fahrzeugen muss unbedingt darauf geachtet werden, dass das korrekte Rettungsmittel mit der ihm zugeordneten Projekt-ID und der richtige Protokolltyp ausgewählt sind.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5002--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Strukturdaten.Standortkennung",
      "path" : "aktin-lm-mind-export.Strukturdaten.Standortkennung",
      "short" : "Standort Rettungsmittel (AGS) (5003)",
      "definition" : "Amtlicher Gemeindeschlüssel des RM-Standortes; BL-LK (Bundesland-Landkreis-Rettungswache;; Bundesland und Landkreis jeweils nach Vorgaben des Gemeindeschlüssels)\nAmtlicher Gemeindeschlüssel des Rettungsmittel-Standorts.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5003--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Strukturdaten.ProjektID",
      "path" : "aktin-lm-mind-export.Strukturdaten.ProjektID",
      "short" : "Projekt-ID (5004)",
      "definition" : "ProjektID\nStandortspezifische Nummer, die von einer zentralen Stelle vergeben und verwaltet wird. Standortverantwortliche sind aufgefordert, sich dort um eine ID-Zuteilung zu bemühen.\nEinmalig in Stammdaten einzupflegen.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5004--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Strukturdaten.Leitstelle",
      "path" : "aktin-lm-mind-export.Strukturdaten.Leitstelle",
      "short" : "Heimatleitstelle (5005)",
      "definition" : "Landkreiskennung der Heimatleitstelle (z.B. S für Stuttgart, OG für Offenburg)\nFür einen Standort immer konstant und sollte automatisiert beim Export zugeordnet werden.\nEinmalig in Stammdaten einzupflegen.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5005--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Strukturdaten.Softwarekennung",
      "path" : "aktin-lm-mind-export.Strukturdaten.Softwarekennung",
      "short" : "Dokumentationssoftware und Version (5006)",
      "definition" : "Kennung des Dokumentationssystems des Rettungsmittels und der Software-Version\nIdentifikation des Dokumentationssystems und der Software-Version, mit der die Einsatzdaten erzeugt wurden.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5006--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten",
      "short" : "Rettungstechnische Daten (5010)",
      "definition" : "Kapitel Rettungstechnische Daten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5010--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.Primaerschluessel",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.Primaerschluessel",
      "short" : "Primärschlüssel (Auftragsnummer Leitstelle) (5011)",
      "definition" : "eindeutiger Primärschlüssel für alle Fälle pro Jahr; Zeichenlimit 20\nInnerhalb eines Leitstellenbereiches darf in einem Kalenderjahr kein Primärschlüssel mehrfach vergeben werden.\nEs ist unbedingt darauf zu achten, dass im NA-Protokoll die NA-Auftragsnummer und im RD-Protokoll die RD- Auftragsnummer verwendet wird!\nBei mehreren Patienten in einem Einsatz, soll von der \"Heimatleitstelle\" für jeden Patienten eine separate Auftragsnummer zugeteilt werden. Diese ist ggf. anzufordern. Dort wo dies leitstellen-/abrechnungsseitig nicht möglich ist, soll der Primärschlüssel im jeweiligen Datensatz durch ein eindeutiges Suffix gekennzeichnet werden (bspw.\nAuftragsnummer der Leitstelle ergänzt mit -01 bis -99 oder mit -A bis -Z)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5011--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.EinsatzArt",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.EinsatzArt",
      "short" : "Einsatzart (5012)",
      "definition" : "Art des RD-Einsatzes/Notarzteinsatzes Für die Auswahl des zutreffenden Codes ist der Status zum Zeitpunkt der Alarmierung des dokumentierenden Rettungsmittels durch die Leitstelle maßgeblich.\n(d.h. in einem NA-Protokoll dürfen unter EinsatzArt nur Ausprägungen mit dem Inhalt \"mit (physisch anwesendem) NA\" dokumentiert werden, auch wenn der NA nachgefordert wurde und die primäre Alarmierung des RTW ohne NA erfolgte.\nIm RD-Protokoll dürfen - sofern bei Alarmierung des RTW (noch) keine Alarmierung eines NA/TNA erfolgt ist - unter EinsatzArt nur Ausprägungen mit dem Inhalt \"ohne NA\" dokumentiert werden, auch wenn es später zu einer NA- Nachforderung kam.)\nEinsatzarten \"mit (physisch anwesendem) NA\" (01, 03, 05, 07) bzw. \"mit...TNA\" (02, 03, 06, 07) sind immer dann auszuwählen, wenn bis zum Zeitpunkt der Alarmierung des dokumentierenden RM ein NA oder ein TNA ebenfalls alarmiert wurden.\nDienstfahrt und Pause sind organisatorische Einsatzarten, die in keinem Bezug zu einem beabsichtigten oder tatsächlichen Patientenkontakt stehen (beispielsweise Fahrt in die Kfz-Werkstatt). Ein Materialtransport, für den ein Patientenbezug hergestellt werden kann (z.B. Transport eines Inkubators durch einen RTW zu einem anderen Einsatz)\nist nicht mit Dienstfahrt zu kodieren.\nWenn ein RTW von der Leitstelle einen Krankentransportauftrag erhalten hat, ist als EinsatzArt Krankentransport auszuwählen.\nCodes 09-12 nicht im DIVI Protokoll abgebildet\n\nID: 2.16.840.1.113883.2.6.60.9.2.5012--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.Gemeindeschluessel",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.Gemeindeschluessel",
      "short" : "Gemeindeschlüssel Einsatzort (5013)",
      "definition" : "Amtlicher Gemeindeschlüssel des Einsatzortes\nQuelle ist das Statistische Bundesamt. Der Amtliche Gemeindeschlüssel (AGS) ist ein 8-stelliger Schlüssel zur eindeutigen Identifizierung einer Gemeinde mit den Bestandteilen: Bundesland (2 Stellen), Regierungsbezirk (1 Stelle), Kreis (2 Stellen) und Gemeinde (3 Stellen)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5013--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.Postleitzahl",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.Postleitzahl",
      "short" : "Postleitzahl Einsatzort (5014)",
      "definition" : "Postleitzahl des Einsatzortes\nPLZ des Einsatzortes - diese ist bei Einsätzen am Wohnort des Patienten zumeist der Versichertenkarte zu entnehmen.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5014--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.GeoEinsatzort",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.GeoEinsatzort",
      "short" : "Geokoordinaten Einsatzort (5015)",
      "definition" : "Geokoordinaten des Einsatzortes; GPS Geo-Koordinaten im Dezimalformat [WGS 84]\nDie Koordinaten werden in der Reihenfolge Breitengrad, Längengrad mit Komma getrennt angegeben.\nFormat: 99.999999,99.999999\n\nID: 2.16.840.1.113883.2.6.60.9.2.5015--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.EinsatzortTyp",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.EinsatzortTyp",
      "short" : "Art des Einsatzortes (5016)",
      "definition" : "Beschreibung des Einsatzortes.\nPflicht, außer für Dienstfahrten und Pauseneinsätze\n\nID: 2.16.840.1.113883.2.6.60.9.2.5016--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.RDTransport",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.RDTransport",
      "short" : "Transportierendes Rettungsmittel (5017)",
      "definition" : "Welches Rettungsmittel hat den überwiegenden Anteil des Transports des Patienten (hinsichtlich der Transportstrecke)\ndurchgeführt?\n\"Transport durch NAW\" ist nur auszuwählen, wenn es sich bei dem RM von vornherein um einen NAW gehandelt hat (ein RTW, bei dem der NA den Transport begleitet, bleibt ein RTW)\nBei gemeinsamem Einsatz von RTW und NA identische Dokumentation in RD- und NA-Protokoll Pflicht, außer für Dienstfahrten und Pauseneinsätze\n\nID: 2.16.840.1.113883.2.6.60.9.2.5017--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.AerztlBegleit",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.AerztlBegleit",
      "short" : "Ärztliche Transportbegleitung (5018)",
      "definition" : "Ärztliche Begleitung\nWurde der Transport ärztlich begleitet? Wenn ja, von wem?\nPflicht für NA- und RD-Protokolle bei Einsätzen mit durchgeführtem Transport Bei gemeinsamem Einsatz von RTW und NA identische Dokumentation in RD- und NA-Protokoll\n\nID: 2.16.840.1.113883.2.6.60.9.2.5018--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.NotarztNachgefordert",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.NotarztNachgefordert",
      "short" : "Notarzt nachgefordert (5019)",
      "definition" : "Physisch anwesender Notarzt wurde nachgefordert\nBetrifft nur die Nachforderung eines physisch anwesenden Notarztes (nicht eines Telenotarztes).\nNA: Wurden Sie nachgefordert?\nRD: Haben Sie einen Notarzt nachgefordert?\nFalls unbekannt: \"nein\" dokumentieren Pflicht, außer für Dienstfahrten und Pauseneinsätze wenn bei Protokolltyp RD eine Einsatzart ausgewählt wurde, die eine primäre Alarmierung eines (physisch anwesendem) NA zum Ausdruck bringt (01, 03, 05, oder 07) ist die Dokumentation NotarztNachgefordert=ja unzulässig.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5019--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.TNANachgefordert",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.TNANachgefordert",
      "short" : "Telenotarzt nachgefordert (5020)",
      "definition" : "Tele-Notarzt wurde nachgefordert\nBetrifft nur die Nachforderung eines Telenotarztes (nicht eines physisch anwesenden Notarztes).\nNA/RD: Haben Sie einen TNA nachgefordert?\nPflicht, außer für Dienstfahrten und Pauseneinsätze wenn bei Protokolltyp RD eine Einsatzart ausgewählt wurde, die eine primäre Alarmierung eines TNA zum Ausdruck bringt (02, 03, 06, oder 07) ist die Dokumentation TNANachgefordert=ja unzulässig.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5020--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.KeinTranspMitPat",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.KeinTranspMitPat",
      "short" : "Kein Transport trotz Patientenkontakt (5021)",
      "definition" : "Grund für Einsatz ohne Transport trotz Patientenkontakt\nPflicht für Einsätze ohne Transport trotz Patientenkontakt nur für Einsätze ohne Transport, aber mit Patientenkontakt; nicht für Einsätze ohne Patientenkontakt (diese sollen unter KeinTranspOhnePat dokumentiert werden)\n02 = primäre Todesfeststellung (ohne CPR): reine Todesfeststellungen ohne Reanimation (Erstbefunde sind erforderlich, Abschlussbefunde/Diagnosen/RD-Maßnahmen sind nicht erforderlich.)\nDer Grund für die nicht durchgeführte Reanimation muss im Feld Reanimationssituation angegeben werden!\nSobald Reanimationsmaßnahmen durchgeführt wurden, darf im Feld KeinTranspMitPat nicht die 02 ausgewählt werden und im Feld Reanimationssituation muss 01 oder 02 oder 03 gewählt werden.\nErfolglose Reanimationen werden mit dem Code 03 = Patient im Einsatzverlauf verstorben dokumentiert.\nWenn Reanimationsmaßnahmen durch andere erfolgten und bei Eintreffen des eigenen RM der ROSC fortbesteht, darf im Feld KeinTranspMitPat nicht die 02 ausgewählt werden und im Feld Reanimationssituation muss 04 gewählt werden.\nDie Dokumentation über das Vorliegen eines Einsatzes ohne Transport trotz stattgehabtem Patientenkontakt erfolgt in Kombination mit dem Feld RDTransport (01 = kein Patiententransport, trotz Patientenkontakt).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5021--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.KeinTranspOhnePat",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.KeinTranspOhnePat",
      "short" : "Kein Transport ohne Patientenkontakt (5022)",
      "definition" : "Grund für Einsatz ohne Transport, da kein Patientenkontakt\nPflicht für Einsätze ohne Transport wegen fehlendem Patientenkontakt nur für Einsätze ohne Patientenkontakt; nicht für Einsätze mit Patientenkontakt ohne Patiententransport (diese müssen unter KeinTranspMitPat dokumentiert werden)\nDie Dokumentation über das Vorliegen eines Einsatzes ohne Transport aufgrund fehlenden Patientenkontakts erfolgt in Kombination mit dem Feld RDTransport (02 = kein Patiententransport, da kein Patientenkontakt).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5022--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.DokRM",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.DokRM",
      "short" : "Dokumentierendes Rettungsmittel (5023)",
      "definition" : "Rettungsmitteltyp des dokumentierenden Rettungsmittels\nCodierung des Rettungsmittels, welches den Einsatz abwickelt und dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5023--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.BeteilRM",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.BeteilRM",
      "short" : "Beteiligte Rettungsmittel (5024)",
      "definition" : "Rettungsmitteltyp/en des/der beteiligten Rettungsmittel/s\nCodierung der am Einsatz beteiligten Rettungsmittel Wird in der Regel durch die Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5024--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.AerztlQualifikation",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.AerztlQualifikation",
      "short" : "Ärztliche Qualifikation (5025)",
      "definition" : "Fachrichtung/Qualifikation des Notarztes/Transportarztes\nPflicht für NA-Protokolle, außer für Dienstfahrten oder Pauseneinsätze Es ist immer die Fachrichtung/Qualifikation des dokumentierenden Arztes einzutragen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5025--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RettungstechnischeDaten.StatusPersonal",
      "path" : "aktin-lm-mind-export.RettungstechnischeDaten.StatusPersonal",
      "short" : "Qualifikation Personal (5026)",
      "definition" : "Status des Personals\nQualifikation des höchstqualifizierten Mitarbeiters auf dem Rettungsmittel. Beim notarztbesetzten Rettungsmittel die des Notarztes, beim nicht NA-besetzten Rettungsmittel die des Rettungsdienstmitarbeitenden.\nPflicht, außer für Dienstfahrten und Pauseneinsätze\n\nID: 2.16.840.1.113883.2.6.60.9.2.5026--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf",
      "short" : "Zeiten Einsatzablauf (5037)",
      "definition" : "Kapitel Zeiten Einsatzablauf\n\nID: 2.16.840.1.113883.2.6.60.9.2.5037--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.Einsatzdatum",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.Einsatzdatum",
      "short" : "Einsatzdatum (5038)",
      "definition" : "Einsatzdatum\nEinsatzdatum bezieht sich auf den Zeitpunkt der Alarmierung.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5038--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "date"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.SymptombeginnVor24h",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.SymptombeginnVor24h",
      "short" : "Symptombeginn länger als 24 h (5039)",
      "definition" : "Bestehen die Symptome länger als 24 Stunden oder ist dies unbekannt?\nPflicht für NA-Protokolle bei Primäreinsätzen, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine primäre Todesfeststellung (ohne CPR) oder eine Hilfeleistung oder eine Unterstützung eines anderen RM handelt.\nPflicht für RD-Protokolle bei Primäreinsätzen ohne erkennbare Beteiligung eines physisch anwesenden NA, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine primäre Todesfeststellung (ohne CPR) oder eine Hilfeleistung oder eine Unterstützung eines anderen RM handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5039--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.Symptombeginn",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.Symptombeginn",
      "short" : "Zeitpunkt Symptombeginn (5040)",
      "definition" : "Ereigniszeitpunkt, Unfallzeitpunkt, Kollapszeitpunkt,; Zeitpunkt Symptom-/Beschwerdebeginn\nWenn der Symptombeginn bzw. Unfall-/Ereignis-/Kollapszeitpunkt (bekannt oder geschätzt) innerhalb von 24 Stunden vor Alarmierung liegt, ist die Uhrzeit hier anzugeben.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5040--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.SymptombeginnGesichert",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.SymptombeginnGesichert",
      "short" : "Symptombeginn gesichert oder geschätzt (5041)",
      "definition" : "Ist der Symptombeginn gesichert oder geschätzt?\nGibt es belastbare Angaben zum Symptombeginn durch Patienten, Angehörige, Zeugen, etc.?\nPflicht, wenn Symptombeginn innerhalb der letzten 24 Stunden.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5041--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitNotfallmeldung",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitNotfallmeldung",
      "short" : "Eingang Notruf (5042)",
      "definition" : "Zeitpunkt Eingang Notfallmeldung in LST\nDefinition: Zeitpunkt des Anrufes (Aufschaltzeitpunkt aus Leitstellen-Datensatz)\nWird in der Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5042--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitAlarm",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitAlarm",
      "short" : "Alarmierung (5043)",
      "definition" : "Zeitpunkt Alarm/Auftragsvergabe\nDefinition: Auslösung Alarm durch LST Wird in der Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5043--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitAusruecken",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitAusruecken",
      "short" : "Ausrücken (Status 3) (5044)",
      "definition" : "Zeitpunkt Abfahrt/Abflug Standort; Status 3\nDefinition: Ausrücken des einsatzklaren Rettungsmittels (Besatzung komplett!)\nWird in der Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5044--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitAnkunftEinsatzort",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitAnkunftEinsatzort",
      "short" : "Ankunft Einsatzort (Status 4) (5045)",
      "definition" : "Zeitpunkt Ankunft Einsatzort; Status 4\nDefinition: Ankunft des dokumentierenden RM am Einsatzort.\nWird in der Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5045--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitAnkunftPatientPatientenkontakt",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitAnkunftPatientPatientenkontakt",
      "short" : "Ankunft beim Patienten (5046)",
      "definition" : "Zeitpunkt Ankunft Patient\nDefinition: Ankunft der Rettungsmittelbesatzung beim Patienten bzw. Beginn der Übernahme des Patienten bei Sekundäreinsätzen.\nPflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder die Unterstützung eines anderen RM handelt.\nPflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport oder um eine Hilfeleistung oder die Unterstützung eines anderen RM handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5046--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitTransportbeginn",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitTransportbeginn",
      "short" : "Transportbeginn (Status 7) (5047)",
      "definition" : "Zeitpunkt Transportbeginn; Status 7\nDefinition: Beginn des Patiententransportes.\nWird in der Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5047--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitEintreffenTransportziel",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitEintreffenTransportziel",
      "short" : "Ankunft Transportziel (Status 8) (5048)",
      "definition" : "Zeitpunkt Eintreffen Transportziel; Status 8\nDefinition: Fahrzeug trifft am Transportziel ein Wird in der Leitstelle dokumentiert.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5048--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitUebergabePatient",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitUebergabePatient",
      "short" : "Patientenübergabe (5049)",
      "definition" : "Übergabe des Patienten an Weiterbehandler\nDefinition: Übergabe an Personal der Zielklinik/Praxis oder Übergabe an anderes Rettungsmittel (Übergang der Verantwortung für den Patienten).\nBei Einsätzen ohne Patiententransport optional als Abschluss der Behandlung.\nPflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat (Übergabezeitpunkt an Klinik bzw. an anderes transportierendes RM, wenn dokumentierender NA den Transport nicht begleitet)\nPflicht für RD-Protokolle, wenn ein Patiententransport durch das dokumentierende RM stattgefunden hat und keine notärztliche Begleitung erfolgt bzw. die Begleitung ausschließlich durch einen TNA durchgeführt wurde.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5049--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitEinsatzende",
      "path" : "aktin-lm-mind-export.ZeitenEinsatzablauf.ZeitEinsatzende",
      "short" : "Einsatzende (5050)",
      "definition" : "Zeitpunkt Einsatzende\nDefinition: Einsatz ist abgeschlossen (inkl. aller mit dem Einsatz zusammenhängenden Arbeiten wie z.B.\nDesinfektionstätigkeiten und Dokumentation).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5050--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Patientendaten",
      "path" : "aktin-lm-mind-export.Patientendaten",
      "short" : "Patientendaten (5051)",
      "definition" : "Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.\nPflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich beim dokumentierenden Rettungsmittel um einen Krankentransport, eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5051--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Patientendaten.Alter",
      "path" : "aktin-lm-mind-export.Patientendaten.Alter",
      "short" : "Alter (5052)",
      "definition" : "Alter des Patienten Spezifische Dokumentation für Kinder unter einem Monat (siehe Codes) Angabe in vollendeten Jahren und Lebensmonaten (Bezugspunkt ist die Eintreffzeit). Ab dem 29. Lebenstag gilt der erste Lebensmonat als vollendet. In diesem Fall ist der Wert 000:01 zu übermitteln Wenn das Alter nicht bekannt ist, soll es geschätzt werden. Auch in seltenen Fällen, wenn die Schätzung des Alters schwierig ist, soll trotzdem eine grobe Vermutung dokumentiert werden Wertebereich: 000:01 bis 125:00 (Jahre:Monate) Exportformat MIND: JJJ:MM (Jahre:Monate), Wertebereich 000:01 bis 125:00; 999:00 = Neugeboren (Geburt bis 28. Tag).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5052--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Patientendaten.ValiditaetAlter",
      "path" : "aktin-lm-mind-export.Patientendaten.ValiditaetAlter",
      "short" : "Alter gesichert oder geschätzt (5053)",
      "definition" : "Ist das Alter gesichert oder geschätzt?\n\nID: 2.16.840.1.113883.2.6.60.9.2.5053--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Patientendaten.Geschlecht",
      "path" : "aktin-lm-mind-export.Patientendaten.Geschlecht",
      "short" : "Geschlecht (5054)",
      "definition" : "Geschlecht des Patienten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5054--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde",
      "short" : "Erste Messwerte und Befunde (5074)",
      "definition" : "Erste gemessenene Werte bzw. erste erhobene Befunde\nPflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.\nPflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport, eine Hilfeleistung, eine Unterstützung eines anderen Rettungsmittels oder um eine Verlegung mit physisch anwesendem Notarzt handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5074--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Bewusstsein1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Bewusstsein1",
      "short" : "Bewusstseinslage (5075)",
      "definition" : "Bewusstseinslage\nEs ist die jeweils beste Ausprägung zu wählen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5075--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.GlasgowComaScale1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.GlasgowComaScale1",
      "short" : "GCS (5076)",
      "definition" : "Glasgow Coma Scale Bei Seitendifferenz bessere Seite Wertebereich: 3 bis 15\n\nID: 2.16.840.1.113883.2.6.60.9.2.5076--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.NeurologischeAuffaelligkeiten1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.NeurologischeAuffaelligkeiten1",
      "short" : "Neurologische Auffälligkeiten (5077)",
      "definition" : "Neurologische Auffälligkeiten sNIHSS-EMS Items und BEFAST werden abgebildet. die Dokumentation von Schweregraden und der Körperseite ist im MIND nicht vorgesehen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5077--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.SystolischerBlutdruck1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.SystolischerBlutdruck1",
      "short" : "Blutdruck systolisch (5078)",
      "definition" : "Systolischer Blutdruck; Messwert in mmHg Bedeutet RR-Messung durchgeführt, wenn Angabe im Wertebereich oder 999. Wertebereich: 0 bis 300\n\nID: 2.16.840.1.113883.2.6.60.9.2.5078--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.EKGBefund1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.EKGBefund1",
      "short" : "EKG-Befund (5079)",
      "definition" : "EKG-Befund\nHier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).\nFür QS wird EKG als durchgeführt gewertet, wenn Angabe ungleich -1.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5079--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Herzfrequenz1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Herzfrequenz1",
      "short" : "Herzfrequenz (5080)",
      "definition" : "Herzfrequenz; Messwert in /min Vom Monitor abgelesene Herzfrequenz pro Minute (ggf. palpatorisch oder pulsoximetrisch bestimmte Pulsfrequenz, wenn kein EKG abgeleitet wurde). Wertebereich: 0 bis 300\n\nID: 2.16.840.1.113883.2.6.60.9.2.5080--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Atemfrequenz1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Atemfrequenz1",
      "short" : "Atemfrequenz (5081)",
      "definition" : "Atemfrequenz; Messwert in /min Ausgezählte oder vom Monitor abgelesene Atemfrequenz pro Minute. Wertebereich: 0 bis 98\n\nID: 2.16.840.1.113883.2.6.60.9.2.5081--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Sauerstoffsaettigung1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Sauerstoffsaettigung1",
      "short" : "Sauerstoffsättigung (SpO₂) (5082)",
      "definition" : "Sauerstoffsättigung; Messwert in % Bedeutet Pulsoxymetrie durchgeführt, wenn Angabe im Wertebereich oder 999. Der Erstbefund der Sauerstoffsättigung sollte möglichst vor Therapie mit Sauerstoff ermittelt werden. Wertebereich: 0 bis 100\n\nID: 2.16.840.1.113883.2.6.60.9.2.5082--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Rekapillarisierungszeit",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Rekapillarisierungszeit",
      "short" : "Rekapillarisierungszeit (5083)",
      "definition" : "Rekapillarisierungszeit; Messwert in s Wertebereich: 1 bis 10\n\nID: 2.16.840.1.113883.2.6.60.9.2.5083--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Schmerzempfinden1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Schmerzempfinden1",
      "short" : "Schmerz (NRS) (5084)",
      "definition" : "Schmerzempfinden nach Numerischer Rating Scala (NRS) Erstbefund des Schmerzempfindens vor dem Einleiten von Maßnahmen. Wertebereich: 0 bis 10\n\nID: 2.16.840.1.113883.2.6.60.9.2.5084--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Schmerzerleben",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Schmerzerleben",
      "short" : "Schmerz tolerabel (5085)",
      "definition" : "Mit dem Schmerzerleben soll der subjektive Bedarf eines Patienten nach einer Schmerztherapie zum Ausdruck gebracht werden und damit deren Indikation dokumentiert werden.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5085--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Blutzuckerwert1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Blutzuckerwert1",
      "short" : "Blutzucker (5086)",
      "definition" : "Blutzucker; Messwert in mg/dl bzw. mmol/l Bedeutet Blutzuckermessung durchgeführt, wenn Angabe im Wertebereich, 997, 998 oder 999 Wertebereich: 0 bis 900 bei Einheit mg/dl Wertebereich: 0.0 bis 50.0 bei Einheit mmol/l\n\nID: 2.16.840.1.113883.2.6.60.9.2.5086--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.BlutzuckerEinheit",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.BlutzuckerEinheit",
      "short" : "Einheit Blutzucker (5087)",
      "definition" : "Ermöglicht die Dokumentation der im jeweiligen Bundesland / Rettungsdienstbereich gültigen Maßeinheit für den Blutzuckerwert\n\nID: 2.16.840.1.113883.2.6.60.9.2.5087--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Temperatur",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Temperatur",
      "short" : "Körpertemperatur (5088)",
      "definition" : "Temperatur; Messwert in Grad Celsius Bedeutet Temperatur-Messung durchgeführt, wenn Angabe im Wertebereich oder 99.9. Keine explizite Ortsangabe, wenn möglich zentral (Tympanon) Wertebereich: 20.0 bis 50.0\n\nID: 2.16.840.1.113883.2.6.60.9.2.5088--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Atmung1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Atmung1",
      "short" : "Atmung (klinisch) (5089)",
      "definition" : "Klinische Befunde Atmung\nHier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5089--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Hautbefunde",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Hautbefunde",
      "short" : "Hautbefund (5090)",
      "definition" : "Hautbefunde\n\nID: 2.16.840.1.113883.2.6.60.9.2.5090--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Psyche1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Psyche1",
      "short" : "Psychischer Zustand (5091)",
      "definition" : "Psychischer Zustand\nHier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5091--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Pupillenweite1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Pupillenweite1",
      "short" : "Pupillenweite (5092)",
      "definition" : "Pupillenweite\nEs ist die klinisch relevanteste Ausprägung zu dokumentieren\n\nID: 2.16.840.1.113883.2.6.60.9.2.5092--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Lichtreaktion1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.Lichtreaktion1",
      "short" : "Lichtreaktion (5093)",
      "definition" : "Lichtreaktion\n\nID: 2.16.840.1.113883.2.6.60.9.2.5093--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.EtCO2Wert1",
      "path" : "aktin-lm-mind-export.ErsteMesswerteUndBefunde.EtCO2Wert1",
      "short" : "etCO₂ unter Beatmung (5094)",
      "definition" : "erster gemessener etCO2 Wert (unter Beatmung in mmHg gemessen) Bedeutet Kapnometrie durchgeführt, wenn Angabe im Wertebereich oder 999. Pflicht, wenn eine Atemwegssicherung oder eine maschinelle invasive Beatmung (unterstützt oder kontrolliert) dokumentiert ist . Wertebereich: 0 bis 120\n\nID: 2.16.840.1.113883.2.6.60.9.2.5094--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErstbefundeVerlegung",
      "path" : "aktin-lm-mind-export.ErstbefundeVerlegung",
      "short" : "Erstbefunde Verlegung (5116)",
      "definition" : "Pflicht für NA-Protokolle, wenn eine Verlegung mit physisch anwesendem NA oder ein Intensivtransport stattfindet.\n(Für RD-Protokolle ist dieses Kapitel nie Pflicht.)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5116--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErstbefundeVerlegung.VBeatmung",
      "path" : "aktin-lm-mind-export.ErstbefundeVerlegung.VBeatmung",
      "short" : "Beatmung bei Verlegung (5117)",
      "definition" : "Beatmung (außer Heimbeatmung)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5117--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErstbefundeVerlegung.VBeatmungDetail",
      "path" : "aktin-lm-mind-export.ErstbefundeVerlegung.VBeatmungDetail",
      "short" : "Differenzierte Beatmung (FiO₂ > 0,4) (5118)",
      "definition" : "differenzierte Beatmung\nDifferenzierte Beatmung bedeutet FiO2 > 0,4.\nPflicht, wenn im Kapitel \"Erstbefunde Verlegung\" eine Beatmung dokumentiert wurde.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5118--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErstbefundeVerlegung.KatecholaminPflicht",
      "path" : "aktin-lm-mind-export.ErstbefundeVerlegung.KatecholaminPflicht",
      "short" : "Katecholaminpflichtig (5119)",
      "definition" : "Katecholaminpflichtigkeit\n\nID: 2.16.840.1.113883.2.6.60.9.2.5119--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErstbefundeVerlegung.KatecholaminTherapie",
      "path" : "aktin-lm-mind-export.ErstbefundeVerlegung.KatecholaminTherapie",
      "short" : "Mehr als ein Katecholamin (5120)",
      "definition" : "differenzierte Katecholamin-Therapie\nDifferenzierte Katecholamin-Therapie bedeutet mehr als ein Katecholamin.\nPflicht, wenn im Kapitel \"Erstbefunde Verlegung\" eine Katecholaminpflichtigkeit dokumentiert wurde.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5120--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErstbefundeVerlegung.FortlaufendSedierung",
      "path" : "aktin-lm-mind-export.ErstbefundeVerlegung.FortlaufendSedierung",
      "short" : "Laufende Sedierung oder Narkose (5121)",
      "definition" : "fortlaufende Sedierung/Narkose\n\nID: 2.16.840.1.113883.2.6.60.9.2.5121--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErstbefundeVerlegung.VigilanzMinderung",
      "path" : "aktin-lm-mind-export.ErstbefundeVerlegung.VigilanzMinderung",
      "short" : "Vigilanzminderung (GCS < 9) (5122)",
      "definition" : "deutliche Vigilanzminderung mit Einschränkung von Schutzreflexen\nDeutliche Vigilanzminderung mit Einschränkung von Schutzreflexen gilt bei GCS < 9.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5122--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErstbefundeVerlegung.InvasivBlutdruck",
      "path" : "aktin-lm-mind-export.ErstbefundeVerlegung.InvasivBlutdruck",
      "short" : "Invasive Blutdruckmessung (5123)",
      "definition" : "invasive Blutdruckmessung\n\nID: 2.16.840.1.113883.2.6.60.9.2.5123--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErstbefundeVerlegung.SpezDevices",
      "path" : "aktin-lm-mind-export.ErstbefundeVerlegung.SpezDevices",
      "short" : "Spezielle Devices (5124)",
      "definition" : "spezielle Devices\nSiehe Exporthinweise zu Option \"Sonstige\".\n\nID: 2.16.840.1.113883.2.6.60.9.2.5124--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ErstbefundeVerlegung.AnzahlPerfusor",
      "path" : "aktin-lm-mind-export.ErstbefundeVerlegung.AnzahlPerfusor",
      "short" : "Anzahl Perfusoren (5125)",
      "definition" : "Anzahl der Perfusoren; Einstellige numerische Angabe (0 bis 9)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5125--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.EinschaetzungVerlegungsarzt",
      "path" : "aktin-lm-mind-export.EinschaetzungVerlegungsarzt",
      "short" : "Einschätzung ärztliche Verlegungsbegleitung (5126)",
      "definition" : "Pflicht für NA-Protokolle, wenn laut Feld EinsatzArt eine Verlegung mit physisch anwesendem NA oder ein Intensivtransport stattfindet.\n(Für RD-Protokolle ist dieses Kapitel nie Pflicht.)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5126--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.EinschaetzungVerlegungsarzt.IndikationArztbegleitung",
      "path" : "aktin-lm-mind-export.EinschaetzungVerlegungsarzt.IndikationArztbegleitung",
      "short" : "Indikation Arztbegleitung (5127)",
      "definition" : "Indikation Arztbegleitung gegeben\n\nID: 2.16.840.1.113883.2.6.60.9.2.5127--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.EinschaetzungVerlegungsarzt.ZDringlichkeit",
      "path" : "aktin-lm-mind-export.EinschaetzungVerlegungsarzt.ZDringlichkeit",
      "short" : "Zeitliche Dringlichkeit (5128)",
      "definition" : "Einschätzung der zeitlichen Dringlichkeit durch; Transportarzt\n\nID: 2.16.840.1.113883.2.6.60.9.2.5128--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.EinschaetzungVerlegungsarzt.IndikationIT",
      "path" : "aktin-lm-mind-export.EinschaetzungVerlegungsarzt.IndikationIT",
      "short" : "Indikation Intensivtransport (5129)",
      "definition" : "Indikation Intensivtransport\nSiehe Exporthinweise zu Option \"Sonstige\".\nDie Antwort NEIN ist implausibel, wenn im Kapitel \"ErstbefundeVerlegung\" sowohl eine Beatmung als auch eine Katecholaminpflichtigkeit dokumentiert sind.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5129--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Diagnosen",
      "path" : "aktin-lm-mind-export.Diagnosen",
      "short" : "Diagnosen (5130)",
      "definition" : "Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.\nPflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.\nHinweis für BW: Wenn eine Diagnose, für die ein Indikator zur Eignung der Zielklinik oder zur leitliniengerechten Versorgung dieser Diagnose existiert, im Diagnosen-Feld dokumentiert ist, wird auch eine entsprechend geeignete Zielklinik und leitliniengerechte Versorgung erwartet. Eher unwahrscheinliche Differentialdiagnosen sollen im Freitext dokumentiert werden.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5130--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Diagnosen.Diagnose",
      "path" : "aktin-lm-mind-export.Diagnosen.Diagnose",
      "short" : "Verdachtsdiagnosen (5131)",
      "definition" : "Verdachtsdiagnose(n) Hier sollen nur einsatzrelevante Diagnosen und keine Vorerkrankungen dokumentiert werden. (Verdachts-)Diagnose der Notärztin/des Notarztes bzw. der Notfallsanitäterin/des Notfallsanitäters Verstorbene Patienten können mit 1220 = Herz-Kreislauf-Stillstand oder 1813 = SIDS codiert werden. Bei einer Anaphylaxie Grad 4 soll zusätzlich die Diagnose 1220 = Herz-Kreislauf-Stillstand dokumentiert werden. Bei tödlichen Verletzungen soll zusätzlich die Diagnose 1220 = Herz-Kreislauf-Stillstand dokumentiert werden. Bitte die Differenzierung zwischen hypertensivem Notfall (mit Organschäden und Lebensgefahr, z.B. AP- Beschwerden, Lungenödem, neurologische Symptome) und hypertensiver Entgleisung (ohne Organschäden/Lebensgefahr) beachten!\n\nID: 2.16.840.1.113883.2.6.60.9.2.5131--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.VerletzungenDetails",
      "path" : "aktin-lm-mind-export.VerletzungenDetails",
      "short" : "Verletzungen im Detail (5144)",
      "definition" : "Pflicht für NA- und RD-Protokolle, wenn mindestens eine Verletzung aus Diagnosecodeliste mit führender 2 vorhanden.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5144--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.VerletzungenDetails.Verletzungsmuster",
      "path" : "aktin-lm-mind-export.VerletzungenDetails.Verletzungsmuster",
      "short" : "Verletzungsmuster (5145)",
      "definition" : "Verletzungsmuster\nPolytrauma: Gleichzeitig entstandene Verletzungen mehrerer Körperregionen oder Organsysteme, wobei wenigstens eine Verletzung oder die Kombination mehrerer lebensbedrohlich ist.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5145--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.VerletzungenDetails.Unfallursache",
      "path" : "aktin-lm-mind-export.VerletzungenDetails.Unfallursache",
      "short" : "Unfallursache (5146)",
      "definition" : "Unfallursache\n\nID: 2.16.840.1.113883.2.6.60.9.2.5146--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.VerletzungenDetails.Unfallmechanismus",
      "path" : "aktin-lm-mind-export.VerletzungenDetails.Unfallmechanismus",
      "short" : "Unfallmechanismus (5147)",
      "definition" : "Unfallmechanismus\n\nID: 2.16.840.1.113883.2.6.60.9.2.5147--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.VerletzungenDetails.Unfallhergang",
      "path" : "aktin-lm-mind-export.VerletzungenDetails.Unfallhergang",
      "short" : "Unfallhergang (5148)",
      "definition" : "Unfallhergang\n\nID: 2.16.840.1.113883.2.6.60.9.2.5148--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.VerletzungenDetails.HelmPat",
      "path" : "aktin-lm-mind-export.VerletzungenDetails.HelmPat",
      "short" : "Helm getragen (5149)",
      "definition" : "Helm Patient\nHat der/die Verunfallte zum Zeitpunkt des Unfalls einen Helm getragen?\n\nID: 2.16.840.1.113883.2.6.60.9.2.5149--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Scores",
      "path" : "aktin-lm-mind-export.Scores",
      "short" : "Scores (5157)",
      "definition" : "Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt..\nPflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport, eine Hilfeleistung, eine Unterstützung eines anderen Rettungsmittels oder um eine Verlegung mit physisch anwesendem Notarzt handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5157--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Scores.NACAScore",
      "path" : "aktin-lm-mind-export.Scores.NACAScore",
      "short" : "NACA-Score (5158)",
      "definition" : "Subjektive Einschätzung der Schwere der Erkrankung oder Verletzung durch das rettungsdienstliche Personal. Es gilt die jeweils schlimmste Ausprägung im Einsatzverlauf.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5158--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Scores.MNACAScore",
      "path" : "aktin-lm-mind-export.Scores.MNACAScore",
      "short" : "M-NACA-Score (berechnet) (5159)",
      "definition" : "M-NACAScore\nObjektivierung des NACA Scores.\nSoll aus dokumentierten Feldern berechnet werden!\n\nID: 2.16.840.1.113883.2.6.60.9.2.5159--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RDMassnahmen",
      "path" : "aktin-lm-mind-export.RDMassnahmen",
      "short" : "Rettungsdienstliche Maßnahmen (5160)",
      "definition" : "Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.\nPflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5160--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RDMassnahmen.Airway",
      "path" : "aktin-lm-mind-export.RDMassnahmen.Airway",
      "short" : "Atemwegsmaßnahmen (5161)",
      "definition" : "Airway Maßnahmen\nbei vorbestehendem Tracheostoma ohne eigene Maßnahmen soll \"keine Maßnahmen durchgeführt\" codiert werden\n\nID: 2.16.840.1.113883.2.6.60.9.2.5161--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RDMassnahmen.Atemunterst",
      "path" : "aktin-lm-mind-export.RDMassnahmen.Atemunterst",
      "short" : "Atemunterstützung und Beatmung (5162)",
      "definition" : "Atemunterstützung - Beatmung\n\nID: 2.16.840.1.113883.2.6.60.9.2.5162--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RDMassnahmen.CirculationZugang",
      "path" : "aktin-lm-mind-export.RDMassnahmen.CirculationZugang",
      "short" : "Gefäßzugang (5163)",
      "definition" : "Medikamentenzugang\n\nID: 2.16.840.1.113883.2.6.60.9.2.5163--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RDMassnahmen.SpezMassn",
      "path" : "aktin-lm-mind-export.RDMassnahmen.SpezMassn",
      "short" : "Spezielle Maßnahmen (5164)",
      "definition" : "Spezielle Maßnahmen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5164--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RDMassnahmen.EKG12Kanal",
      "path" : "aktin-lm-mind-export.RDMassnahmen.EKG12Kanal",
      "short" : "12-Kanal-EKG (5165)",
      "definition" : "Dokumentation eines 12-Kanal-EKGs\nPflicht bei dokumentiertem ACS, STEMI oder Thoraxschmerz unklarer Genese\n\nID: 2.16.840.1.113883.2.6.60.9.2.5165--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RDMassnahmen.Medizintechnik",
      "path" : "aktin-lm-mind-export.RDMassnahmen.Medizintechnik",
      "short" : "Medizintechnik (5166)",
      "definition" : "Medizintechnik\n\nID: 2.16.840.1.113883.2.6.60.9.2.5166--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RDMassnahmen.LagTrans",
      "path" : "aktin-lm-mind-export.RDMassnahmen.LagTrans",
      "short" : "Lagerung und Rettungstechnik (5167)",
      "definition" : "Lagerungs- und Rettungstechnik\nMit HWS-Immobilisation ist nicht nur die Anlage einer Cervicalstütze gemeint, sondern auch andere Methoden der Immobilisation wie z.B. Headblocks.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5167--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RDMassnahmen.DurchfHeilkundlMassn",
      "path" : "aktin-lm-mind-export.RDMassnahmen.DurchfHeilkundlMassn",
      "short" : "Eigenverantwortliche heilkundliche Maßnahmen (5168)",
      "definition" : "Durchführung heilkundlicher Maßnahmen\nHiermit sind durchgeführte heilkundliche Maßnahmen durch Notfallsanitäter gemeint\n\nID: 2.16.840.1.113883.2.6.60.9.2.5168--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.RDMassnahmen.Behandlungspfad",
      "path" : "aktin-lm-mind-export.RDMassnahmen.Behandlungspfad",
      "short" : "Behandlungspfad (5169)",
      "definition" : "Hier soll dokumentiert werden, welcher Behandlungspfad genutzt wurde (sinngleich Standardarbeitsanweisungen, Algorithmen, Handlungsempfehlungen etc. nach örtlicher Vorgabe)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5169--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.MedikamentoeseTherapie",
      "path" : "aktin-lm-mind-export.MedikamentoeseTherapie",
      "short" : "Medikamentöse Therapie (5199)",
      "definition" : "Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.\nPflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5199--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.MedikamentoeseTherapie.MedikamentengabeEintrag",
      "path" : "aktin-lm-mind-export.MedikamentoeseTherapie.MedikamentengabeEintrag",
      "short" : "Einzelne Medikamentengabe (5281)",
      "definition" : "Eine einzelne Medikamentengabe: das Medikament mit Applikationsweg und die zugehörige Dosis. Die Gruppe wird je Medikament wiederholt.\nDie Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt Medikamente und Dosis als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt. Im MIND-Export bleiben die Felder flach.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5281--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.MedikamentoeseTherapie.MedikamentengabeEintrag.Medikamentengabe",
      "path" : "aktin-lm-mind-export.MedikamentoeseTherapie.MedikamentengabeEintrag.Medikamentengabe",
      "short" : "Medikamente (5200)",
      "definition" : "Medikamentencodes für Art des Medikaments und Applikationsweg\nNur einsatzrelevante Medikamente dokumentieren.\nAuch eine Vorbehandlung durch Andere soll dokumentiert werden, da diese für verschiedene Indikatoren relevant sein kann (für jede Medikamenten-Gruppe separat dokumentierbar).\nDauermedikation und Verabreichung durch Andere (Hausarzt, andere Rettungsmittel etc.): nn97xx\n\nID: 2.16.840.1.113883.2.6.60.9.2.5200--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.MedikamentoeseTherapie.InfusionsgabeEintrag",
      "path" : "aktin-lm-mind-export.MedikamentoeseTherapie.InfusionsgabeEintrag",
      "short" : "Einzelne Infusionsgabe (5282)",
      "definition" : "Eine einzelne Infusionsgabe: die Infusion mit Applikationsweg und die zugehörige Menge. Die Gruppe wird je Infusion wiederholt.\nDie Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt Infusionen und Infusionsmenge als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt. Im MIND-Export bleiben die Felder flach.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5282--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.MedikamentoeseTherapie.InfusionsgabeEintrag.Infusionsgabe",
      "path" : "aktin-lm-mind-export.MedikamentoeseTherapie.InfusionsgabeEintrag.Infusionsgabe",
      "short" : "Infusionen (5201)",
      "definition" : "Medikamentencodes für Art der Infusion und Applikationsweg\nNur einsatzrelevante Medikamente dokumentieren Dauermedikation und Verabreichung durch Andere (Hausarzt, andere Rettungsmittel etc.): nn97xx\n\nID: 2.16.840.1.113883.2.6.60.9.2.5201--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT",
      "short" : "Abschlussbefunde bei Transport (5206)",
      "definition" : "Abschlussbefunde bei Transport\nPflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat. Sofern der dokumentierende NA den Transport nicht begleitet, müssen die Befunde zum Zeitpunkt der Übergabe an das andere Rettungsmittel dokumentiert werden (d.h. für Feld OrtPatUeberg i.d.R. 15 = Einsatzstelle).\nPflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5206--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.Bewusstsein2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.Bewusstsein2",
      "short" : "Bewusstseinslage (5207)",
      "definition" : "Bewusstseinslage\n\nID: 2.16.840.1.113883.2.6.60.9.2.5207--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.GlasgowComaScale2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.GlasgowComaScale2",
      "short" : "GCS (5208)",
      "definition" : "Glasgow Coma Scale Bei Seitendifferenz bessere Seite. Wertebereich: 3 bis 15\n\nID: 2.16.840.1.113883.2.6.60.9.2.5208--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.NeurologischeAuffaelligkeiten2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.NeurologischeAuffaelligkeiten2",
      "short" : "Neurologische Auffälligkeiten (5209)",
      "definition" : "Neurologische Auffälligkeiten sNIHSS-EMS Items und BEFAST werden abgebildet. die Dokumentation von Schweregraden und der Körperseite ist im MIND nicht vorgesehen\n\nID: 2.16.840.1.113883.2.6.60.9.2.5209--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.SystolischerBlutdruck2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.SystolischerBlutdruck2",
      "short" : "Blutdruck systolisch (5210)",
      "definition" : "Systolischer Blutdruck; Messwert in mmHg Bedeutet RR-Messung durchgeführt, wenn Angabe im Wertebereich oder 999. Wertebereich: 0 bis 300\n\nID: 2.16.840.1.113883.2.6.60.9.2.5210--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.EKGBefund2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.EKGBefund2",
      "short" : "EKG-Befund (5211)",
      "definition" : "EKG-Befund\nSollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).\nFür QS wird EKG als durchgeführt gewertet, wenn Angabe ungleich -1.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5211--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.Herzfrequenz2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.Herzfrequenz2",
      "short" : "Herzfrequenz (5212)",
      "definition" : "Herzfrequenz; Messwert in /min Vom Monitor abgelesene Herzfrequenz pro Minute (ggf. palpatorisch oder pulsoximetrisch bestimmte Pulsfrequenz, wenn kein EKG abgeleitet wurde). Wertebereich: 0 bis 300\n\nID: 2.16.840.1.113883.2.6.60.9.2.5212--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.Atemfrequenz2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.Atemfrequenz2",
      "short" : "Atemfrequenz (5213)",
      "definition" : "Atemfrequenz; Messwert in /min Ausgezählte oder vom Monitor abgelesene Atemfrequenz pro Minute. Wertebereich: 0 bis 98\n\nID: 2.16.840.1.113883.2.6.60.9.2.5213--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.Sauerstoffsaettigung2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.Sauerstoffsaettigung2",
      "short" : "Sauerstoffsättigung (SpO₂) (5214)",
      "definition" : "Sauerstoffsättigung; Messwert in % Dieser Wert wird ggf. unter Sauerstofftherapie gemessen Bedeutet Pulsoxymetrie durchgeführt, wenn Angabe im Wertebereich oder 999. Wertebereich: 0 bis 100\n\nID: 2.16.840.1.113883.2.6.60.9.2.5214--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.Schmerzempfinden2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.Schmerzempfinden2",
      "short" : "Schmerz (NRS) (5215)",
      "definition" : "Schmerzempfinden nach Numerischer Rating Scala (NRS) Wertebereich: 0 bis 10\n\nID: 2.16.840.1.113883.2.6.60.9.2.5215--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.Atmung2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.Atmung2",
      "short" : "Atmung (klinisch) (5216)",
      "definition" : "Klinische Befunde Atmung\nSollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5216--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.Psyche2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.Psyche2",
      "short" : "Psychischer Zustand (5217)",
      "definition" : "Psychischer Zustand\nSollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).\n\nID: 2.16.840.1.113883.2.6.60.9.2.5217--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.Pupillenweite2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.Pupillenweite2",
      "short" : "Pupillenweite (5218)",
      "definition" : "Pupillenweite\n\nID: 2.16.840.1.113883.2.6.60.9.2.5218--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.Lichtreaktion2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.Lichtreaktion2",
      "short" : "Lichtreaktion (5219)",
      "definition" : "Lichtreaktion\n\nID: 2.16.840.1.113883.2.6.60.9.2.5219--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.SoSiTransport",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.SoSiTransport",
      "short" : "Sondersignal bei Transport (5220)",
      "definition" : "Sondersignal bei Transport:\nSondersignalverwendung des transportierenden Rettungsmittels. Bei Patiententransport durch Hubschrauber: 01 = Ja Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat, der durch den dokumentierenden NA begleitet wurde.\nPflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5220--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBT.OrtPatUeberg",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBT.OrtPatUeberg",
      "short" : "Übergabeort (5221)",
      "definition" : "Der Ort, an dem der Patient primär übergeben wird. Sollten mehrere Auswahlmöglichkeiten zutreffen, ist die für die Weiterversorgung des jeweiligen Patienten spezifischste anzugeben. Sofern der dokumentierende NA den Transport nicht begleitet, ist i.d.R.\n15 = Einsatzstelle zutreffend.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5221--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBTAV",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBTAV",
      "short" : "Abschlussbefunde bei Transport und ambulanter Versorgung (5241)",
      "definition" : "Abschlussbefunde bei Transport und ambulanter Versorgung\nPflicht für NA- und RD-Protokolle, wenn die Diagnose Hypoglykämie gestellt wurde oder wenn eine Atemwegssicherung oder eine maschinelle invasive Beatmung (unterstützt oder kontrolliert) stattgefunden hat\n\nID: 2.16.840.1.113883.2.6.60.9.2.5241--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBTAV.Blutzuckerwert2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBTAV.Blutzuckerwert2",
      "short" : "Blutzucker (letzter Wert) (5242)",
      "definition" : "Blutzucker; Messwert in mg/dl bzw. mmol/l Bedeutet Blutzuckermessung durchgeführt, wenn Angabe im Wertebereich, 997, 998 oder 999 Wertebereich: 0 bis 900 bei Einheit mg/dl Wertebereich: 0.0 bis 50.0 bei Einheit mmol/l\n\nID: 2.16.840.1.113883.2.6.60.9.2.5242--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.AbschlussBefundeBTAV.EtCO2Wert2",
      "path" : "aktin-lm-mind-export.AbschlussBefundeBTAV.EtCO2Wert2",
      "short" : "etCO₂ (letzter Wert) (5243)",
      "definition" : "etCO2 Wert (zuletzt unter Beatmung in mmHg gemessen): Bedeutet Kapnometrie durchgeführt, wenn Angabe im Wertebereich oder 999. Pflicht wenn Atemwegssicherung oder maschinelle invasive Beatmung (unterstützt oder kontrolliert) dokumentiert. Wertebereich: 0 bis 120\n\nID: 2.16.840.1.113883.2.6.60.9.2.5243--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Zielklinik",
      "path" : "aktin-lm-mind-export.Zielklinik",
      "short" : "Zielklinik (5244)",
      "definition" : "Pflicht für NA-Protokolle, wenn es sich bei dem dokumentierenden Rettungsmittel um ein bodengebundenes notarztbesetztes Rettungsmittel handelt, ein Patiententransport stattfindet und der Notarzt den Transport begleitet oder der RTW den Transport ohne ärztliche Begleitung durchführt.\nPflicht für NA-Protokolle, wenn es sich bei dem dokumentierenden Rettungsmittel um ein luftgebundenes notarztbesetztes Rettungsmittel handelt, ein Patiententransport stattfindet und der Notarzt den Transport begleitet oder der RTW den Transport ohne ärztliche Begleitung durchführt.\nPflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird\n\nID: 2.16.840.1.113883.2.6.60.9.2.5244--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Zielklinik.NummerZK",
      "path" : "aktin-lm-mind-export.Zielklinik.NummerZK",
      "short" : "Kennung Zielklinik (5245)",
      "definition" : "Kennung der Zielklinik Standortnummer nach §293 Absatz 6 SGB V aus dem bundesweiten Verzeichnis der Standorte der nach § 108 SGB V zugelassenen Krankenhäuser und ihrer Ambulanzen. Falls nur die Standort-ID bekannt ist (= erste 6 Stellen der Standortnummer) ist diese nach der 6. Stelle mit \"0\" (Null) auf 9 Stellen aufzufüllen: Standortnummer (9-stellig: 77nnnnnnn) oder Standort-ID (6-stellig: 77nnnn000) der Zielklinik. Einmalige Anlage aller regelhaft angefahrenen/angeflogenen Krankenhäuser der Akutversorgung in Stammdatenbank erforderlich. Für Einrichtungen ohne Standortnummer müssen auf örtlicher Ebene alternative Definitionen getroffen werden. 000001001-000009990 = ID aus Krankenhausverzeichnis (Transportziele) für die Datenlieferung an die SQR-BW 770000000-779999999 = Standortnummer\n\nID: 2.16.840.1.113883.2.6.60.9.2.5245--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Zielklinik.AnmeldungPatient",
      "path" : "aktin-lm-mind-export.Zielklinik.AnmeldungPatient",
      "short" : "Voranmeldung erfolgt (5246)",
      "definition" : "Wurde der Patient in der Zielklinik angemeldet?; Muss bei Patiententransport angegeben werden, auch wenn die Anmeldung durch die Leitstelle erfolgt. Patientenanmeldung durch Fahrzeugbesatzung oder Leitstellenpersonal. Mindestens einmal pro Patient erforderlich. Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat, der durch den dokumentierenden NA begleitet wurde. Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5246--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.EinsatzBesonderheiten",
      "path" : "aktin-lm-mind-export.EinsatzBesonderheiten",
      "short" : "Einsatzbesonderheiten (5250)",
      "definition" : "Kapitel Einsatzbesonderheiten\n\nID: 2.16.840.1.113883.2.6.60.9.2.5250--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.EinsatzBesonderheiten.Einsatzbesonderheiten",
      "path" : "aktin-lm-mind-export.EinsatzBesonderheiten.Einsatzbesonderheiten",
      "short" : "Einsatzbesonderheiten (5251)",
      "definition" : "Einsatzbesonderheiten Abweichung von medizinischen Standards, Abweichung vom Zeitablauf, erhöhter Aufwand. Ablehnung indizierter Maßnahmen (z.B. Diagnostik, Therapie) durch Patienten: 02. Transportverweigerung ist im Feld KeinTranspMitPat zu dokumentieren (04 = Patient lehnt Transport ab). Pflicht, außer für Dienstfahrten und Pauseneinsätze\n\nID: 2.16.840.1.113883.2.6.60.9.2.5251--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.EinsatzBesonderheiten.PreEmergencyStatus",
      "path" : "aktin-lm-mind-export.EinsatzBesonderheiten.PreEmergencyStatus",
      "short" : "Zustand vor dem Notfall (5252)",
      "definition" : "Schwere der Vorerkrankungen, Zustand vor Eintritt des Notfalls.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5252--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Reanimation",
      "path" : "aktin-lm-mind-export.Reanimation",
      "short" : "Reanimation (5253)",
      "definition" : "Pflicht für NA-Protokolle, wenn die Diagnose Herz-Kreislauf-Stillstand, ein SIDS, eine primäre Todesfeststellung (ohne CPR) oder \"Patient im Einsatzverlauf verstorben\" dokumentiert wurde.\nPflicht für RD-Protokolle, wenn die Diagnose Herz-Kreislauf-Stillstand dokumentiert wurde, oder bei einer Todesfeststellung bzw. einer Dokumentation des Todes im Einsatzverlauf, aber nur wenn eine Notfallrettung ohne erkennbare primäre NA-Beteiligung vorliegt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5253--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.Reanimation.Reanimationssituation",
      "path" : "aktin-lm-mind-export.Reanimation.Reanimationssituation",
      "short" : "Reanimationssituation (5254)",
      "definition" : "Wurde eine Reanimation durchgeführt?\nEine begonnene Reanimation ist mit 01 oder 02 oder 03 zu dokumentieren.\nBei primärer Todesfeststellung (ohne CPR) ist nur \"Reanimation nicht durchgeführt...\" zulässig.\nOhne Patientenkontakt ist nur \"keine Reanimationssituation (kein Tod/kein Kreislaufstillstand)\" zulässig.\nBei Diagnose Herz-Kreislauf-Stillstand oder SIDS bzw. bei Dokumentation \"Patient im Einsatzverlauf verstorben\" ist \"keine Reanimationssituation (kein Tod/kein Kreislaufstillstand)\" unzulässig.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5254--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails",
      "path" : "aktin-lm-mind-export.ReanimationDetails",
      "short" : "Reanimation im Detail (5255)",
      "definition" : "Pflicht für NA-Protokolle, wenn dokumentierendes Rettungsmittel Reanimation durchgeführt hat.\nPflicht für RD-Protokolle, wenn dokumentierendes Rettungsmittel Reanimation durchgeführt hat und eine Notfallrettung ohne erkennbare NA-Beteiligung bzw. -Nachforderung vorliegt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5255--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.Reanimationstechnik",
      "path" : "aktin-lm-mind-export.ReanimationDetails.Reanimationstechnik",
      "short" : "Reanimationstechnik (5256)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.9.2.5256--20260921000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.URKRSTST",
      "path" : "aktin-lm-mind-export.ReanimationDetails.URKRSTST",
      "short" : "Vermutete Ursache Kreislaufstillstand (5257)",
      "definition" : "Vermutete Ursache des Kreislaufstillstandes\nDie internationalen Vorgaben des Utstein-Style Protokolls unterscheiden die Ursachen eines Kreislaufstillstandes in mehreren Sektionen. Gefragt ist die aus Sicht des Notarztes vermutliche Ursache.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5257--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.SPORT",
      "path" : "aktin-lm-mind-export.ReanimationDetails.SPORT",
      "short" : "Zusammenhang mit Sport (5258)",
      "definition" : "Zusammenhang mit sportlicher Aktivität:\nBesteht ein Zusammenhang des Kreislaufstillstandes mit sportlicher Aktivität?\n\nID: 2.16.840.1.113883.2.6.60.9.2.5258--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.ZEOFR",
      "path" : "aktin-lm-mind-export.ReanimationDetails.ZEOFR",
      "short" : "Eintreffen First Responder (5259)",
      "definition" : "Zeitstempel Eintreffen First Responder Angabe von Datum und Uhrzeit\nEintreffzeit eines First Responders als \"Vorausversorger\" neben dem regulären Rettungsdienst am Einsatzort.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5259--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.ZCKB",
      "path" : "aktin-lm-mind-export.ReanimationDetails.ZCKB",
      "short" : "Kollaps beobachtet durch (5260)",
      "definition" : "Person Kollaps beobachtet\nWer hat den Kollaps beobachtet? Ersthelfer entspricht dem nichtmedizinischen Personal bzw. Laien.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5260--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.ZCHDM",
      "path" : "aktin-lm-mind-export.ReanimationDetails.ZCHDM",
      "short" : "Herzdruckmassage begonnen durch (5261)",
      "definition" : "Person Herzdruckmassage begonnen\nWer hat mit der Herzdruckmassage begonnen bzw. den Beginn angeordnet? (Es ist die jeweils am höchsten qualifizierte anwesende Person zu dokumentieren)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5261--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.ZCDEFI",
      "path" : "aktin-lm-mind-export.ReanimationDetails.ZCDEFI",
      "short" : "Erste Defibrillation durch (5262)",
      "definition" : "Person Defibrillation durchgeführt\nWer hat die erste Defibrillation durchgeführt bzw. angeordnet? (Es ist die jeweils am höchsten qualifizierte anwesende Person zu kodieren.)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5262--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.ZHDM",
      "path" : "aktin-lm-mind-export.ReanimationDetails.ZHDM",
      "short" : "Beginn Herzdruckmassage (5263)",
      "definition" : "Zeitpunkt Beginn Herzdruckmassage; Angabe von Datum und Uhrzeit\nErster Zeitpunkt, zu dem mit der Herzdruckmassage begonnen wurde, ggf. schätzen.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5263--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.ZDEFI1",
      "path" : "aktin-lm-mind-export.ReanimationDetails.ZDEFI1",
      "short" : "Zeitpunkt erste Defibrillation (5264)",
      "definition" : "Zeitpunkt erste Defibrillation; Angabe von Datum und Uhrzeit\nZeitpunkt der ersten Defibrillation.\nPflicht für NA-Protokolle, wenn eine Defibrillation durch den KTW, RTW oder NA dokumentiert wurde Pflicht für RD-Protokolle, wenn eine Defibrillation durch den KTW oder RTW dokumentiert wurde und eine Notfallrettung ohne erkennbare NA-Beteiligung bzw. -Nachforderung vorliegt.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5264--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.ZROSC1",
      "path" : "aktin-lm-mind-export.ReanimationDetails.ZROSC1",
      "short" : "Zeitpunkt erster ROSC (5265)",
      "definition" : "Zeitpunkt 1. ROSC; Angabe von Datum und Uhrzeit\nBei Wiedereintritt eines Eigenkreislaufs (ROSC) ist die Zeit zu notieren. Ab diesem Zeitpunkt hat der Patient einen eigenen Kreislauf mit einem messbaren Puls. Auch wenn dieser wieder zusammenbricht.\nROSC = return of spontaneous circulation (Spontankreislauf)\n\nID: 2.16.840.1.113883.2.6.60.9.2.5265--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.ROSC",
      "path" : "aktin-lm-mind-export.ReanimationDetails.ROSC",
      "short" : "ROSC erreicht (5266)",
      "definition" : "Erreichen eines Spontankreislaufs\nKonnte durch die Reanimationsmaßnahmen jemals ein spontaner Kreislauf > 20 Sekunden etabliert werden?\nWenn laut Feld KHAUF \"Krankenhausaufnahme mit ROSC\", dann in Feld ROSC nur \"jemals ROSC\" zulässig.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5266--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.KHAUF",
      "path" : "aktin-lm-mind-export.ReanimationDetails.KHAUF",
      "short" : "Zustand bei Klinikaufnahme (5267)",
      "definition" : "Patientenzustand bei Krankenhausaufnahme\nZustand bei Übergabe an die Zielklinik.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5267--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-mind-export.ReanimationDetails.ZTOD",
      "path" : "aktin-lm-mind-export.ReanimationDetails.ZTOD",
      "short" : "Ende der Reanimationsmaßnahmen (5268)",
      "definition" : "Zeitpunkt TOD; Angabe von Datum und Uhrzeit\nBeendigungszeitpunkt der Reanimationsmaßnahmen.\n\nID: 2.16.840.1.113883.2.6.60.9.2.5268--20260921000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    }]
  }
}

```
