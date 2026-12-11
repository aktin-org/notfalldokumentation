# Medikamente und Infusionen (DIVI/MIND 7.1) nach ATC - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: Medikamente und Infusionen (DIVI/MIND 7.1) nach ATC 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-medikamente-atc",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-medikamente-atc",
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.22.3"
  },
  "version" : "2.0.0",
  "name" : "AKTIN_CM_medikamente_atc",
  "title" : "Medikamente und Infusionen (DIVI/MIND 7.1) nach ATC",
  "status" : "draft",
  "experimental" : false,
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
  "description" : "Ordnet die Codes der Wertelisten „Medikamente“ und „Infusionen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), dem Wirkstoff oder der Stoffklasse in der ATC-Klassifikation zu. Ziel ist Medication.code beziehungsweise medicationCodeableConcept. Die Codes der Spezifikation verbinden Wirkstoff und Applikationsweg, der Applikationsweg steht in der ConceptMap aktin-cm-medikamente-applikationsweg. Grundlage ist die ConceptMap MindMedikamentengabe2SnomedAtc von Till Koch (Repository till-ko/de-ems, Stand 30.10.2026), hier in zwei ConceptMaps aufgeteilt, an die Codes des Datensatzes 7.1.2 angepasst und geprüft.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente",
    "target" : "http://fhir.de/CodeSystem/bfarm/atc",
    "element" : [{
      "code" : "1001iv",
      "display" : "Fentanyl i.v.",
      "target" : [{
        "code" : "N02AB03",
        "display" : "fentanyl",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1001io",
      "display" : "Fentanyl i.o.",
      "target" : [{
        "code" : "N02AB03",
        "display" : "fentanyl",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1001im",
      "display" : "Fentanyl i.m.",
      "target" : [{
        "code" : "N02AB03",
        "display" : "fentanyl",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1001sc",
      "display" : "Fentanyl s.c.",
      "target" : [{
        "code" : "N02AB03",
        "display" : "fentanyl",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1001nl",
      "display" : "Fentanyl nasal",
      "target" : [{
        "code" : "N02AB03",
        "display" : "fentanyl",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1001sl",
      "display" : "Fentanyl sublingual/bukkal",
      "target" : [{
        "code" : "N02AB03",
        "display" : "fentanyl",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1001td",
      "display" : "Fentanyl transdermal",
      "target" : [{
        "code" : "N02AB03",
        "display" : "fentanyl",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1002iv",
      "display" : "Morphin i.v.",
      "target" : [{
        "code" : "N02AA01",
        "display" : "morphine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1002io",
      "display" : "Morphin i.o.",
      "target" : [{
        "code" : "N02AA01",
        "display" : "morphine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1002im",
      "display" : "Morphin i.m.",
      "target" : [{
        "code" : "N02AA01",
        "display" : "morphine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1002sc",
      "display" : "Morphin s.c.",
      "target" : [{
        "code" : "N02AA01",
        "display" : "morphine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1002nl",
      "display" : "Morphin nasal",
      "target" : [{
        "code" : "N02AA01",
        "display" : "morphine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1002po",
      "display" : "Morphin oral",
      "target" : [{
        "code" : "N02AA01",
        "display" : "morphine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1002td",
      "display" : "Morphin transdermal",
      "target" : [{
        "code" : "N02AA01",
        "display" : "morphine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1003iv",
      "display" : "Piritramid i.v.",
      "target" : [{
        "code" : "N02AC03",
        "display" : "piritramide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1003io",
      "display" : "Piritramid i.o.",
      "target" : [{
        "code" : "N02AC03",
        "display" : "piritramide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1003im",
      "display" : "Piritramid i.m.",
      "target" : [{
        "code" : "N02AC03",
        "display" : "piritramide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1003sc",
      "display" : "Piritramid s.c.",
      "target" : [{
        "code" : "N02AC03",
        "display" : "piritramide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1004iv",
      "display" : "Sufentanil i.v.",
      "target" : [{
        "code" : "N01AH03",
        "display" : "sufentanil",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1004io",
      "display" : "Sufentanil i.o.",
      "target" : [{
        "code" : "N01AH03",
        "display" : "sufentanil",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1004nl",
      "display" : "Sufentanil nasal",
      "target" : [{
        "code" : "N01AH03",
        "display" : "sufentanil",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1004sl",
      "display" : "Sufentanil sublingual/bukkal",
      "target" : [{
        "code" : "N01AH03",
        "display" : "sufentanil",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1005iv",
      "display" : "anderes Opioid i.v.",
      "target" : [{
        "code" : "N02A",
        "display" : "OPIOIDS",
        "equivalence" : "wider",
        "comment" : "ATC N02A als Sammelgruppe für Opioide."
      }]
    },
    {
      "code" : "1005io",
      "display" : "anderes Opioid i.o.",
      "target" : [{
        "code" : "N02A",
        "display" : "OPIOIDS",
        "equivalence" : "wider",
        "comment" : "ATC N02A als Sammelgruppe für Opioide."
      }]
    },
    {
      "code" : "1005im",
      "display" : "anderes Opioid i.m.",
      "target" : [{
        "code" : "N02A",
        "display" : "OPIOIDS",
        "equivalence" : "wider",
        "comment" : "ATC N02A als Sammelgruppe für Opioide."
      }]
    },
    {
      "code" : "1005sc",
      "display" : "anderes Opioid s.c.",
      "target" : [{
        "code" : "N02A",
        "display" : "OPIOIDS",
        "equivalence" : "wider",
        "comment" : "ATC N02A als Sammelgruppe für Opioide."
      }]
    },
    {
      "code" : "1005nl",
      "display" : "anderes Opioid nasal",
      "target" : [{
        "code" : "N02A",
        "display" : "OPIOIDS",
        "equivalence" : "wider",
        "comment" : "ATC N02A als Sammelgruppe für Opioide."
      }]
    },
    {
      "code" : "1005po",
      "display" : "anderes Opioid oral",
      "target" : [{
        "code" : "N02A",
        "display" : "OPIOIDS",
        "equivalence" : "wider",
        "comment" : "ATC N02A als Sammelgruppe für Opioide."
      }]
    },
    {
      "code" : "1005sl",
      "display" : "anderes Opioid sublingual/bukkal",
      "target" : [{
        "code" : "N02A",
        "display" : "OPIOIDS",
        "equivalence" : "wider",
        "comment" : "ATC N02A als Sammelgruppe für Opioide."
      }]
    },
    {
      "code" : "1005rl",
      "display" : "anderes Opioid rektal",
      "target" : [{
        "code" : "N02A",
        "display" : "OPIOIDS",
        "equivalence" : "wider",
        "comment" : "ATC N02A als Sammelgruppe für Opioide."
      }]
    },
    {
      "code" : "1005td",
      "display" : "anderes Opioid transdermal",
      "target" : [{
        "code" : "N02A",
        "display" : "OPIOIDS",
        "equivalence" : "wider",
        "comment" : "ATC N02A als Sammelgruppe für Opioide."
      }]
    },
    {
      "code" : "1006iv",
      "display" : "Metamizol i.v.",
      "target" : [{
        "code" : "N02BB02",
        "display" : "metamizole sodium",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1006io",
      "display" : "Metamizol i.o.",
      "target" : [{
        "code" : "N02BB02",
        "display" : "metamizole sodium",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1006po",
      "display" : "Metamizol oral",
      "target" : [{
        "code" : "N02BB02",
        "display" : "metamizole sodium",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1007iv",
      "display" : "Paracetamol i.v.",
      "target" : [{
        "code" : "N02BE01",
        "display" : "paracetamol",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1007io",
      "display" : "Paracetamol i.o.",
      "target" : [{
        "code" : "N02BE01",
        "display" : "paracetamol",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1007po",
      "display" : "Paracetamol oral",
      "target" : [{
        "code" : "N02BE01",
        "display" : "paracetamol",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1007rl",
      "display" : "Paracetamol rektal",
      "target" : [{
        "code" : "N02BE01",
        "display" : "paracetamol",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1008iv",
      "display" : "Oxycodon i.v.",
      "target" : [{
        "code" : "N02AA05",
        "display" : "oxycodone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1008io",
      "display" : "Oxycodon i.o.",
      "target" : [{
        "code" : "N02AA05",
        "display" : "oxycodone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1008sc",
      "display" : "Oxycodon s.c.",
      "target" : [{
        "code" : "N02AA05",
        "display" : "oxycodone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1008po",
      "display" : "Oxycodon oral",
      "target" : [{
        "code" : "N02AA05",
        "display" : "oxycodone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1008sl",
      "display" : "Oxycodon sublingual/bukkal",
      "target" : [{
        "code" : "N02AA05",
        "display" : "oxycodone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1009iv",
      "display" : "Ketamin/Esketamin i.v.",
      "target" : [{
        "code" : "N01AX",
        "display" : "Other general anesthetics",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1009io",
      "display" : "Ketamin/Esketamin i.o.",
      "target" : [{
        "code" : "N01AX",
        "display" : "Other general anesthetics",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1009im",
      "display" : "Ketamin/Esketamin i.m.",
      "target" : [{
        "code" : "N01AX",
        "display" : "Other general anesthetics",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1009sc",
      "display" : "Ketamin/Esketamin s.c.",
      "target" : [{
        "code" : "N01AX",
        "display" : "Other general anesthetics",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1009nl",
      "display" : "Ketamin/Esketamin nasal",
      "target" : [{
        "code" : "N01AX",
        "display" : "Other general anesthetics",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1009ih",
      "display" : "Ketamin/Esketamin inhalativ",
      "target" : [{
        "code" : "N01AX",
        "display" : "Other general anesthetics",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1009rl",
      "display" : "Ketamin/Esketamin rektal",
      "target" : [{
        "code" : "N01AX",
        "display" : "Other general anesthetics",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1010iv",
      "display" : "NSAID (z.B. Ibuprofen, Diclofenac) i.v.",
      "target" : [{
        "code" : "M01A",
        "display" : "ANTIINFLAMMATORY AND ANTIRHEUMATIC PRODUCTS, NON-STEROIDS",
        "equivalence" : "wider",
        "comment" : "ATC M01A als Sammelgruppe für nichtsteroidale Antirheumatika."
      }]
    },
    {
      "code" : "1010io",
      "display" : "NSAID (z.B. Ibuprofen, Diclofenac) i.o.",
      "target" : [{
        "code" : "M01A",
        "display" : "ANTIINFLAMMATORY AND ANTIRHEUMATIC PRODUCTS, NON-STEROIDS",
        "equivalence" : "wider",
        "comment" : "ATC M01A als Sammelgruppe für nichtsteroidale Antirheumatika."
      }]
    },
    {
      "code" : "1010po",
      "display" : "NSAID (z.B. Ibuprofen, Diclofenac) oral",
      "target" : [{
        "code" : "M01A",
        "display" : "ANTIINFLAMMATORY AND ANTIRHEUMATIC PRODUCTS, NON-STEROIDS",
        "equivalence" : "wider",
        "comment" : "ATC M01A als Sammelgruppe für nichtsteroidale Antirheumatika."
      }]
    },
    {
      "code" : "1010rl",
      "display" : "NSAID (z.B. Ibuprofen, Diclofenac) rektal",
      "target" : [{
        "code" : "M01A",
        "display" : "ANTIINFLAMMATORY AND ANTIRHEUMATIC PRODUCTS, NON-STEROIDS",
        "equivalence" : "wider",
        "comment" : "ATC M01A als Sammelgruppe für nichtsteroidale Antirheumatika."
      }]
    },
    {
      "code" : "1011sc",
      "display" : "Lokalanästhetikum (z.B. Lidocain) s.c.",
      "target" : [{
        "code" : "N01B",
        "display" : "ANESTHETICS, LOCAL",
        "equivalence" : "wider",
        "comment" : "ATC N01B als Sammelgruppe für Lokalanästhetika."
      }]
    },
    {
      "code" : "1011td",
      "display" : "Lokalanästhetikum (z.B. Lidocain) transdermal",
      "target" : [{
        "code" : "N01B",
        "display" : "ANESTHETICS, LOCAL",
        "equivalence" : "wider",
        "comment" : "ATC N01B als Sammelgruppe für Lokalanästhetika."
      }]
    },
    {
      "code" : "1097xx",
      "display" : "vorbehandelt mit Analgetika (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "N02",
        "display" : "ANALGESICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1098iv",
      "display" : "sonstiges Analgetikum i.v.",
      "target" : [{
        "code" : "N02",
        "display" : "ANALGESICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1098io",
      "display" : "sonstiges Analgetikum i.o.",
      "target" : [{
        "code" : "N02",
        "display" : "ANALGESICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1098im",
      "display" : "sonstiges Analgetikum i.m.",
      "target" : [{
        "code" : "N02",
        "display" : "ANALGESICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1098sc",
      "display" : "sonstiges Analgetikum s.c.",
      "target" : [{
        "code" : "N02",
        "display" : "ANALGESICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1098nl",
      "display" : "sonstiges Analgetikum nasal",
      "target" : [{
        "code" : "N02",
        "display" : "ANALGESICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1098ih",
      "display" : "sonstiges Analgetikum inhalativ",
      "target" : [{
        "code" : "N02",
        "display" : "ANALGESICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1098po",
      "display" : "sonstiges Analgetikum oral",
      "target" : [{
        "code" : "N02",
        "display" : "ANALGESICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1098sl",
      "display" : "sonstiges Analgetikum sublingual/bukkal",
      "target" : [{
        "code" : "N02",
        "display" : "ANALGESICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1098rl",
      "display" : "sonstiges Analgetikum rektal",
      "target" : [{
        "code" : "N02",
        "display" : "ANALGESICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1098td",
      "display" : "sonstiges Analgetikum transdermal",
      "target" : [{
        "code" : "N02",
        "display" : "ANALGESICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1101iv",
      "display" : "Betablocker i.v.",
      "target" : [{
        "code" : "C07",
        "display" : "BETA BLOCKING AGENTS",
        "equivalence" : "wider",
        "comment" : "ATC C07 als Sammelgruppe für Betablocker."
      }]
    },
    {
      "code" : "1101io",
      "display" : "Betablocker i.o.",
      "target" : [{
        "code" : "C07",
        "display" : "BETA BLOCKING AGENTS",
        "equivalence" : "wider",
        "comment" : "ATC C07 als Sammelgruppe für Betablocker."
      }]
    },
    {
      "code" : "1101po",
      "display" : "Betablocker oral",
      "target" : [{
        "code" : "C07",
        "display" : "BETA BLOCKING AGENTS",
        "equivalence" : "wider",
        "comment" : "ATC C07 als Sammelgruppe für Betablocker."
      }]
    },
    {
      "code" : "1102iv",
      "display" : "Amiodaron i.v.",
      "target" : [{
        "code" : "C01BD01",
        "display" : "amiodarone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1102io",
      "display" : "Amiodaron i.o.",
      "target" : [{
        "code" : "C01BD01",
        "display" : "amiodarone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1102po",
      "display" : "Amiodaron oral",
      "target" : [{
        "code" : "C01BD01",
        "display" : "amiodarone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1103iv",
      "display" : "Adenosin i.v.",
      "target" : [{
        "code" : "C01EB10",
        "display" : "adenosine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1103io",
      "display" : "Adenosin i.o.",
      "target" : [{
        "code" : "C01EB10",
        "display" : "adenosine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1104iv",
      "display" : "Atropin i.v.",
      "target" : [{
        "code" : "A03BA01",
        "display" : "atropine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1104io",
      "display" : "Atropin i.o.",
      "target" : [{
        "code" : "A03BA01",
        "display" : "atropine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1105iv",
      "display" : "Verapamil i.v.",
      "target" : [{
        "code" : "C08DA01",
        "display" : "verapamil",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1105io",
      "display" : "Verapamil i.o.",
      "target" : [{
        "code" : "C08DA01",
        "display" : "verapamil",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1105po",
      "display" : "Verapamil oral",
      "target" : [{
        "code" : "C08DA01",
        "display" : "verapamil",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1106iv",
      "display" : "Ajmalin i.v.",
      "target" : [{
        "code" : "C01BA05",
        "display" : "ajmaline",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1106io",
      "display" : "Ajmalin i.o.",
      "target" : [{
        "code" : "C01BA05",
        "display" : "ajmaline",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1107iv",
      "display" : "Digitalisglykosid i.v.",
      "target" : [{
        "code" : "C01AA",
        "display" : "Digitalis glycosides",
        "equivalence" : "wider",
        "comment" : "ATC C01AA als Sammelgruppe für Digitalisglykoside."
      }]
    },
    {
      "code" : "1107io",
      "display" : "Digitalisglykosid i.o.",
      "target" : [{
        "code" : "C01AA",
        "display" : "Digitalis glycosides",
        "equivalence" : "wider",
        "comment" : "ATC C01AA als Sammelgruppe für Digitalisglykoside."
      }]
    },
    {
      "code" : "1108iv",
      "display" : "Lidocain i.v.",
      "target" : [{
        "code" : "C01BB01",
        "display" : "lidocaine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1108io",
      "display" : "Lidocain i.o.",
      "target" : [{
        "code" : "C01BB01",
        "display" : "lidocaine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1197xx",
      "display" : "vorbehandelt mit Antiarrhythmika (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "C01B",
        "display" : "ANTIARRHYTHMICS, CLASS I AND III",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1198iv",
      "display" : "sonstiges Antiarrhythmikum i.v.",
      "target" : [{
        "code" : "C01B",
        "display" : "ANTIARRHYTHMICS, CLASS I AND III",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1198io",
      "display" : "sonstiges Antiarrhythmikum i.o.",
      "target" : [{
        "code" : "C01B",
        "display" : "ANTIARRHYTHMICS, CLASS I AND III",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1198im",
      "display" : "sonstiges Antiarrhythmikum i.m.",
      "target" : [{
        "code" : "C01B",
        "display" : "ANTIARRHYTHMICS, CLASS I AND III",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1198sc",
      "display" : "sonstiges Antiarrhythmikum s.c.",
      "target" : [{
        "code" : "C01B",
        "display" : "ANTIARRHYTHMICS, CLASS I AND III",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1198nl",
      "display" : "sonstiges Antiarrhythmikum nasal",
      "target" : [{
        "code" : "C01B",
        "display" : "ANTIARRHYTHMICS, CLASS I AND III",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1198ih",
      "display" : "sonstiges Antiarrhythmikum inhalativ",
      "target" : [{
        "code" : "C01B",
        "display" : "ANTIARRHYTHMICS, CLASS I AND III",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1198po",
      "display" : "sonstiges Antiarrhythmikum oral",
      "target" : [{
        "code" : "C01B",
        "display" : "ANTIARRHYTHMICS, CLASS I AND III",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1198sl",
      "display" : "sonstiges Antiarrhythmikum sublingual/bukkal",
      "target" : [{
        "code" : "C01B",
        "display" : "ANTIARRHYTHMICS, CLASS I AND III",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1198rl",
      "display" : "sonstiges Antiarrhythmikum rektal",
      "target" : [{
        "code" : "C01B",
        "display" : "ANTIARRHYTHMICS, CLASS I AND III",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1198td",
      "display" : "sonstiges Antiarrhythmikum transdermal",
      "target" : [{
        "code" : "C01B",
        "display" : "ANTIARRHYTHMICS, CLASS I AND III",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1201iv",
      "display" : "Flumazenil i.v.",
      "target" : [{
        "code" : "V03AB25",
        "display" : "flumazenil",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1201io",
      "display" : "Flumazenil i.o.",
      "target" : [{
        "code" : "V03AB25",
        "display" : "flumazenil",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1201nl",
      "display" : "Flumazenil nasal",
      "target" : [{
        "code" : "V03AB25",
        "display" : "flumazenil",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1202po",
      "display" : "Carbo medicinalis (Kohle) oral",
      "target" : [{
        "code" : "A07BA01",
        "display" : "medicinal charcoal",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1203iv",
      "display" : "Naloxon i.v.",
      "target" : [{
        "code" : "V03AB15",
        "display" : "naloxone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1203io",
      "display" : "Naloxon i.o.",
      "target" : [{
        "code" : "V03AB15",
        "display" : "naloxone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1203im",
      "display" : "Naloxon i.m.",
      "target" : [{
        "code" : "V03AB15",
        "display" : "naloxone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1203sc",
      "display" : "Naloxon s.c.",
      "target" : [{
        "code" : "V03AB15",
        "display" : "naloxone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1203nl",
      "display" : "Naloxon nasal",
      "target" : [{
        "code" : "V03AB15",
        "display" : "naloxone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1204iv",
      "display" : "Physostigmin i.v.",
      "target" : [{
        "code" : "V03AB19",
        "display" : "physostigmine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1204io",
      "display" : "Physostigmin i.o.",
      "target" : [{
        "code" : "V03AB19",
        "display" : "physostigmine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1205iv",
      "display" : "Atropin (als Antidot) i.v.",
      "target" : [{
        "code" : "A03BA01",
        "display" : "atropine",
        "equivalence" : "wider",
        "comment" : "Atropin wird in der ATC unabhängig vom Anwendungsgrund als A03BA01 klassifiziert."
      }]
    },
    {
      "code" : "1205io",
      "display" : "Atropin (als Antidot) i.o.",
      "target" : [{
        "code" : "A03BA01",
        "display" : "atropine",
        "equivalence" : "wider",
        "comment" : "Atropin wird in der ATC unabhängig vom Anwendungsgrund als A03BA01 klassifiziert."
      }]
    },
    {
      "code" : "1206iv",
      "display" : "Obidoxim i.v.",
      "target" : [{
        "code" : "V03AB13",
        "display" : "obidoxime",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1206io",
      "display" : "Obidoxim i.o.",
      "target" : [{
        "code" : "V03AB13",
        "display" : "obidoxime",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1207iv",
      "display" : "Hydroxocobalamin i.v.",
      "target" : [{
        "code" : "V03AB33",
        "display" : "hydroxocobalamin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1207io",
      "display" : "Hydroxocobalamin i.o.",
      "target" : [{
        "code" : "V03AB33",
        "display" : "hydroxocobalamin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1208iv",
      "display" : "Natriumthiosulfat i.v.",
      "target" : [{
        "code" : "V03AB06",
        "display" : "thiosulfate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1208io",
      "display" : "Natriumthiosulfat i.o.",
      "target" : [{
        "code" : "V03AB06",
        "display" : "thiosulfate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1209iv",
      "display" : "4-Dimethylaminophenol (4-DMAP) i.v.",
      "target" : [{
        "code" : "V03AB27",
        "display" : "4-dimethylaminophenol",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1209io",
      "display" : "4-Dimethylaminophenol (4-DMAP) i.o.",
      "target" : [{
        "code" : "V03AB27",
        "display" : "4-dimethylaminophenol",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1210iv",
      "display" : "Toloniumchlorid (Toluidinblau) i.v.",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider",
        "comment" : "Kein eigener ATC-Code im WHO-Index; Zuordnung zur Antidot-Gruppe V03AB."
      }]
    },
    {
      "code" : "1210io",
      "display" : "Toloniumchlorid (Toluidinblau) i.o.",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider",
        "comment" : "Kein eigener ATC-Code im WHO-Index; Zuordnung zur Antidot-Gruppe V03AB. Aus den übrigen Codes desselben Wirkstoffs abgeleitet."
      }]
    },
    {
      "code" : "1211iv",
      "display" : "Methylthioniniumchlorid (Methylenblau) i.v.",
      "target" : [{
        "code" : "V03AB17",
        "display" : "methylthioninium chloride",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1211io",
      "display" : "Methylthioniniumchlorid (Methylenblau) i.o.",
      "target" : [{
        "code" : "V03AB17",
        "display" : "methylthioninium chloride",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1297xx",
      "display" : "vorbehandelt mit Antidota (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1298iv",
      "display" : "sonstiges Antidot i.v.",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1298io",
      "display" : "sonstiges Antidot i.o.",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1298im",
      "display" : "sonstiges Antidot i.m.",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1298sc",
      "display" : "sonstiges Antidot s.c.",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1298nl",
      "display" : "sonstiges Antidot nasal",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1298ih",
      "display" : "sonstiges Antidot inhalativ",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1298po",
      "display" : "sonstiges Antidot oral",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1298sl",
      "display" : "sonstiges Antidot sublingual/bukkal",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1298rl",
      "display" : "sonstiges Antidot rektal",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1298td",
      "display" : "sonstiges Antidot transdermal",
      "target" : [{
        "code" : "V03AB",
        "display" : "Antidotes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1301iv",
      "display" : "Dimenhydrinat i.v.",
      "target" : [{
        "code" : "R06AA11",
        "display" : "dimenhydrinate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1301io",
      "display" : "Dimenhydrinat i.o.",
      "target" : [{
        "code" : "R06AA11",
        "display" : "dimenhydrinate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1301po",
      "display" : "Dimenhydrinat oral",
      "target" : [{
        "code" : "R06AA11",
        "display" : "dimenhydrinate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1301rl",
      "display" : "Dimenhydrinat rektal",
      "target" : [{
        "code" : "R06AA11",
        "display" : "dimenhydrinate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1302iv",
      "display" : "Metoclopramid i.v.",
      "target" : [{
        "code" : "A03FA01",
        "display" : "metoclopramide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1302io",
      "display" : "Metoclopramid i.o.",
      "target" : [{
        "code" : "A03FA01",
        "display" : "metoclopramide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1302po",
      "display" : "Metoclopramid oral",
      "target" : [{
        "code" : "A03FA01",
        "display" : "metoclopramide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1303iv",
      "display" : "5HT3 Antagonist (z. B. Ondansetron) i.v.",
      "target" : [{
        "code" : "A04AA",
        "display" : "Serotonin (5HT3) antagonists",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1303io",
      "display" : "5HT3 Antagonist (z. B. Ondansetron) i.o.",
      "target" : [{
        "code" : "A04AA",
        "display" : "Serotonin (5HT3) antagonists",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1303po",
      "display" : "5HT3 Antagonist (z. B. Ondansetron) oral",
      "target" : [{
        "code" : "A04AA",
        "display" : "Serotonin (5HT3) antagonists",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1303rl",
      "display" : "5HT3 Antagonist (z. B. Ondansetron) rektal",
      "target" : [{
        "code" : "A04AA",
        "display" : "Serotonin (5HT3) antagonists",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1397xx",
      "display" : "vorbehandelt mit Antiemetika (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "A04",
        "display" : "ANTIEMETICS AND ANTINAUSEANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1398iv",
      "display" : "sonstiges Antiemetikum i.v.",
      "target" : [{
        "code" : "A04",
        "display" : "ANTIEMETICS AND ANTINAUSEANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1398io",
      "display" : "sonstiges Antiemetikum i.o.",
      "target" : [{
        "code" : "A04",
        "display" : "ANTIEMETICS AND ANTINAUSEANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1398im",
      "display" : "sonstiges Antiemetikum i.m.",
      "target" : [{
        "code" : "A04",
        "display" : "ANTIEMETICS AND ANTINAUSEANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1398sc",
      "display" : "sonstiges Antiemetikum s.c.",
      "target" : [{
        "code" : "A04",
        "display" : "ANTIEMETICS AND ANTINAUSEANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1398nl",
      "display" : "sonstiges Antiemetikum nasal",
      "target" : [{
        "code" : "A04",
        "display" : "ANTIEMETICS AND ANTINAUSEANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1398ih",
      "display" : "sonstiges Antiemetikum inhalativ",
      "target" : [{
        "code" : "A04",
        "display" : "ANTIEMETICS AND ANTINAUSEANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1398po",
      "display" : "sonstiges Antiemetikum oral",
      "target" : [{
        "code" : "A04",
        "display" : "ANTIEMETICS AND ANTINAUSEANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1398sl",
      "display" : "sonstiges Antiemetikum sublingual/bukkal",
      "target" : [{
        "code" : "A04",
        "display" : "ANTIEMETICS AND ANTINAUSEANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1398rl",
      "display" : "sonstiges Antiemetikum rektal",
      "target" : [{
        "code" : "A04",
        "display" : "ANTIEMETICS AND ANTINAUSEANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1398td",
      "display" : "sonstiges Antiemetikum transdermal",
      "target" : [{
        "code" : "A04",
        "display" : "ANTIEMETICS AND ANTINAUSEANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1401iv",
      "display" : "Clonazepam i.v.",
      "target" : [{
        "code" : "N03AE01",
        "display" : "clonazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1401io",
      "display" : "Clonazepam i.o.",
      "target" : [{
        "code" : "N03AE01",
        "display" : "clonazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1402iv",
      "display" : "Diazepam i.v.",
      "target" : [{
        "code" : "N05BA01",
        "display" : "diazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1402io",
      "display" : "Diazepam i.o.",
      "target" : [{
        "code" : "N05BA01",
        "display" : "diazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1402im",
      "display" : "Diazepam i.m.",
      "target" : [{
        "code" : "N05BA01",
        "display" : "diazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1402sc",
      "display" : "Diazepam s.c.",
      "target" : [{
        "code" : "N05BA01",
        "display" : "diazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1402po",
      "display" : "Diazepam oral",
      "target" : [{
        "code" : "N05BA01",
        "display" : "diazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1402sl",
      "display" : "Diazepam sublingual/bukkal",
      "target" : [{
        "code" : "N05BA01",
        "display" : "diazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1402nl",
      "display" : "Diazepam nasal",
      "target" : [{
        "code" : "N05BA01",
        "display" : "diazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1402rl",
      "display" : "Diazepam rektal",
      "target" : [{
        "code" : "N05BA01",
        "display" : "diazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1403iv",
      "display" : "Lorazepam i.v.",
      "target" : [{
        "code" : "N05BA06",
        "display" : "lorazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1403io",
      "display" : "Lorazepam i.o.",
      "target" : [{
        "code" : "N05BA06",
        "display" : "lorazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1403im",
      "display" : "Lorazepam i.m.",
      "target" : [{
        "code" : "N05BA06",
        "display" : "lorazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1403sc",
      "display" : "Lorazepam s.c.",
      "target" : [{
        "code" : "N05BA06",
        "display" : "lorazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1403po",
      "display" : "Lorazepam oral",
      "target" : [{
        "code" : "N05BA06",
        "display" : "lorazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1403sl",
      "display" : "Lorazepam sublingual/bukkal",
      "target" : [{
        "code" : "N05BA06",
        "display" : "lorazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1403nl",
      "display" : "Lorazepam nasal",
      "target" : [{
        "code" : "N05BA06",
        "display" : "lorazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1403rl",
      "display" : "Lorazepam rektal",
      "target" : [{
        "code" : "N05BA06",
        "display" : "lorazepam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1404iv",
      "display" : "Midazolam i.v.",
      "target" : [{
        "code" : "N05CD08",
        "display" : "midazolam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1404io",
      "display" : "Midazolam i.o.",
      "target" : [{
        "code" : "N05CD08",
        "display" : "midazolam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1404im",
      "display" : "Midazolam i.m.",
      "target" : [{
        "code" : "N05CD08",
        "display" : "midazolam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1404sc",
      "display" : "Midazolam s.c.",
      "target" : [{
        "code" : "N05CD08",
        "display" : "midazolam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1404po",
      "display" : "Midazolam oral",
      "target" : [{
        "code" : "N05CD08",
        "display" : "midazolam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1404sl",
      "display" : "Midazolam sublingual/bukkal",
      "target" : [{
        "code" : "N05CD08",
        "display" : "midazolam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1404nl",
      "display" : "Midazolam nasal",
      "target" : [{
        "code" : "N05CD08",
        "display" : "midazolam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1404rl",
      "display" : "Midazolam rektal",
      "target" : [{
        "code" : "N05CD08",
        "display" : "midazolam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1405iv",
      "display" : "Phenytoin i.v.",
      "target" : [{
        "code" : "N03AB02",
        "display" : "phenytoin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1405io",
      "display" : "Phenytoin i.o.",
      "target" : [{
        "code" : "N03AB02",
        "display" : "phenytoin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1406iv",
      "display" : "Levetiracetam i.v.",
      "target" : [{
        "code" : "N03AX14",
        "display" : "levetiracetam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1406io",
      "display" : "Levetiracetam i.o.",
      "target" : [{
        "code" : "N03AX14",
        "display" : "levetiracetam",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1497xx",
      "display" : "vorbehandelt mit Sedativa/Antiepileptika (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "N05C",
        "display" : "HYPNOTICS AND SEDATIVES",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      },
      {
        "code" : "N03",
        "display" : "ANTIEPILEPTICS",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      }]
    },
    {
      "code" : "1498iv",
      "display" : "sonstiges Sedativum/Antiepileptikum i.v.",
      "target" : [{
        "code" : "N05C",
        "display" : "HYPNOTICS AND SEDATIVES",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      },
      {
        "code" : "N03",
        "display" : "ANTIEPILEPTICS",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      }]
    },
    {
      "code" : "1498io",
      "display" : "sonstiges Sedativum/Antiepileptikum i.o.",
      "target" : [{
        "code" : "N05C",
        "display" : "HYPNOTICS AND SEDATIVES",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      },
      {
        "code" : "N03",
        "display" : "ANTIEPILEPTICS",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      }]
    },
    {
      "code" : "1498im",
      "display" : "sonstiges Sedativum/Antiepileptikum i.m.",
      "target" : [{
        "code" : "N05C",
        "display" : "HYPNOTICS AND SEDATIVES",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      },
      {
        "code" : "N03",
        "display" : "ANTIEPILEPTICS",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      }]
    },
    {
      "code" : "1498sc",
      "display" : "sonstiges Sedativum/Antiepileptikum s.c.",
      "target" : [{
        "code" : "N05C",
        "display" : "HYPNOTICS AND SEDATIVES",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      },
      {
        "code" : "N03",
        "display" : "ANTIEPILEPTICS",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      }]
    },
    {
      "code" : "1498nl",
      "display" : "sonstiges Sedativum/Antiepileptikum nasal",
      "target" : [{
        "code" : "N05C",
        "display" : "HYPNOTICS AND SEDATIVES",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      },
      {
        "code" : "N03",
        "display" : "ANTIEPILEPTICS",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      }]
    },
    {
      "code" : "1498ih",
      "display" : "sonstiges Sedativum/Antiepileptikum inhalativ",
      "target" : [{
        "code" : "N05C",
        "display" : "HYPNOTICS AND SEDATIVES",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      },
      {
        "code" : "N03",
        "display" : "ANTIEPILEPTICS",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      }]
    },
    {
      "code" : "1498po",
      "display" : "sonstiges Sedativum/Antiepileptikum oral",
      "target" : [{
        "code" : "N05C",
        "display" : "HYPNOTICS AND SEDATIVES",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      },
      {
        "code" : "N03",
        "display" : "ANTIEPILEPTICS",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      }]
    },
    {
      "code" : "1498sl",
      "display" : "sonstiges Sedativum/Antiepileptikum sublingual/bukkal",
      "target" : [{
        "code" : "N05C",
        "display" : "HYPNOTICS AND SEDATIVES",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      },
      {
        "code" : "N03",
        "display" : "ANTIEPILEPTICS",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      }]
    },
    {
      "code" : "1498rl",
      "display" : "sonstiges Sedativum/Antiepileptikum rektal",
      "target" : [{
        "code" : "N05C",
        "display" : "HYPNOTICS AND SEDATIVES",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      },
      {
        "code" : "N03",
        "display" : "ANTIEPILEPTICS",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      }]
    },
    {
      "code" : "1498td",
      "display" : "sonstiges Sedativum/Antiepileptikum transdermal",
      "target" : [{
        "code" : "N05C",
        "display" : "HYPNOTICS AND SEDATIVES",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      },
      {
        "code" : "N03",
        "display" : "ANTIEPILEPTICS",
        "equivalence" : "wider",
        "comment" : "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
      }]
    },
    {
      "code" : "1501iv",
      "display" : "Urapidil i.v.",
      "target" : [{
        "code" : "C02CA06",
        "display" : "urapidil",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1501io",
      "display" : "Urapidil i.o.",
      "target" : [{
        "code" : "C02CA06",
        "display" : "urapidil",
        "equivalence" : "wider",
        "comment" : "Aus den übrigen Codes desselben Wirkstoffs abgeleitet."
      }]
    },
    {
      "code" : "1502iv",
      "display" : "Glyceroltrinitrat i.v.",
      "target" : [{
        "code" : "C01DA02",
        "display" : "glyceryl trinitrate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1502io",
      "display" : "Glyceroltrinitrat i.o.",
      "target" : [{
        "code" : "C01DA02",
        "display" : "glyceryl trinitrate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1502sl",
      "display" : "Glyceroltrinitrat sublingual/bukkal",
      "target" : [{
        "code" : "C01DA02",
        "display" : "glyceryl trinitrate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1503iv",
      "display" : "Clonidin i.v.",
      "target" : [{
        "code" : "C02AC01",
        "display" : "clonidine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1503io",
      "display" : "Clonidin i.o.",
      "target" : [{
        "code" : "C02AC01",
        "display" : "clonidine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1503po",
      "display" : "Clonidin oral",
      "target" : [{
        "code" : "C02AC01",
        "display" : "clonidine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1597xx",
      "display" : "vorbehandelt mit Antihypertensiva/Vasodilatantien (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "C02",
        "display" : "ANTIHYPERTENSIVES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      },
      {
        "code" : "C01D",
        "display" : "VASODILATORS USED IN CARDIAC DISEASES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      }]
    },
    {
      "code" : "1598iv",
      "display" : "sonstiges Antihypertensivum/Vasodilatans i.v.",
      "target" : [{
        "code" : "C02",
        "display" : "ANTIHYPERTENSIVES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      },
      {
        "code" : "C01D",
        "display" : "VASODILATORS USED IN CARDIAC DISEASES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      }]
    },
    {
      "code" : "1598io",
      "display" : "sonstiges Antihypertensivum/Vasodilatans i.o.",
      "target" : [{
        "code" : "C02",
        "display" : "ANTIHYPERTENSIVES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      },
      {
        "code" : "C01D",
        "display" : "VASODILATORS USED IN CARDIAC DISEASES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      }]
    },
    {
      "code" : "1598im",
      "display" : "sonstiges Antihypertensivum/Vasodilatans i.m.",
      "target" : [{
        "code" : "C02",
        "display" : "ANTIHYPERTENSIVES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      },
      {
        "code" : "C01D",
        "display" : "VASODILATORS USED IN CARDIAC DISEASES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      }]
    },
    {
      "code" : "1598sc",
      "display" : "sonstiges Antihypertensivum/Vasodilatans s.c.",
      "target" : [{
        "code" : "C02",
        "display" : "ANTIHYPERTENSIVES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      },
      {
        "code" : "C01D",
        "display" : "VASODILATORS USED IN CARDIAC DISEASES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      }]
    },
    {
      "code" : "1598nl",
      "display" : "sonstiges Antihypertensivum/Vasodilatans nasal",
      "target" : [{
        "code" : "C02",
        "display" : "ANTIHYPERTENSIVES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      },
      {
        "code" : "C01D",
        "display" : "VASODILATORS USED IN CARDIAC DISEASES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      }]
    },
    {
      "code" : "1598ih",
      "display" : "sonstiges Antihypertensivum/Vasodilatans inhalativ",
      "target" : [{
        "code" : "C02",
        "display" : "ANTIHYPERTENSIVES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      },
      {
        "code" : "C01D",
        "display" : "VASODILATORS USED IN CARDIAC DISEASES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      }]
    },
    {
      "code" : "1598po",
      "display" : "sonstiges Antihypertensivum/Vasodilatans oral",
      "target" : [{
        "code" : "C02",
        "display" : "ANTIHYPERTENSIVES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      },
      {
        "code" : "C01D",
        "display" : "VASODILATORS USED IN CARDIAC DISEASES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      }]
    },
    {
      "code" : "1598sl",
      "display" : "sonstiges Antihypertensivum/Vasodilatans sublingual/bukkal",
      "target" : [{
        "code" : "C02",
        "display" : "ANTIHYPERTENSIVES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      },
      {
        "code" : "C01D",
        "display" : "VASODILATORS USED IN CARDIAC DISEASES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      }]
    },
    {
      "code" : "1598rl",
      "display" : "sonstiges Antihypertensivum/Vasodilatans rektal",
      "target" : [{
        "code" : "C02",
        "display" : "ANTIHYPERTENSIVES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      },
      {
        "code" : "C01D",
        "display" : "VASODILATORS USED IN CARDIAC DISEASES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      }]
    },
    {
      "code" : "1598td",
      "display" : "sonstiges Antihypertensivum/Vasodilatans transdermal",
      "target" : [{
        "code" : "C02",
        "display" : "ANTIHYPERTENSIVES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      },
      {
        "code" : "C01D",
        "display" : "VASODILATORS USED IN CARDIAC DISEASES",
        "equivalence" : "wider",
        "comment" : "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
      }]
    },
    {
      "code" : "1601iv",
      "display" : "Salbutamol i.v.",
      "target" : [{
        "code" : "R03CC02",
        "display" : "salbutamol",
        "equivalence" : "wider",
        "comment" : "Inhalativ: R03AC02; intraossär/intravenös: R03CC02."
      }]
    },
    {
      "code" : "1601io",
      "display" : "Salbutamol i.o.",
      "target" : [{
        "code" : "R03CC02",
        "display" : "salbutamol",
        "equivalence" : "wider",
        "comment" : "Inhalativ: R03AC02; intraossär/intravenös: R03CC02."
      }]
    },
    {
      "code" : "1601ih",
      "display" : "Salbutamol inhalativ",
      "target" : [{
        "code" : "R03AC02",
        "display" : "salbutamol",
        "equivalence" : "wider",
        "comment" : "Inhalativ: R03AC02; intraossär/intravenös: R03CC02."
      }]
    },
    {
      "code" : "1602iv",
      "display" : "Reproterol i.v.",
      "target" : [{
        "code" : "R03CC14",
        "display" : "reproterol",
        "equivalence" : "wider",
        "comment" : "Inhalativ: R03AC15; intraossär/intravenös: R03CC14."
      }]
    },
    {
      "code" : "1602io",
      "display" : "Reproterol i.o.",
      "target" : [{
        "code" : "R03CC14",
        "display" : "reproterol",
        "equivalence" : "wider",
        "comment" : "Inhalativ: R03AC15; intraossär/intravenös: R03CC14."
      }]
    },
    {
      "code" : "1602ih",
      "display" : "Reproterol inhalativ",
      "target" : [{
        "code" : "R03AC15",
        "display" : "reproterol",
        "equivalence" : "wider",
        "comment" : "Inhalativ: R03AC15; intraossär/intravenös: R03CC14."
      }]
    },
    {
      "code" : "1603iv",
      "display" : "Ipratropiumbromid i.v.",
      "target" : [{
        "code" : "R03BB01",
        "display" : "ipratropium bromide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1603io",
      "display" : "Ipratropiumbromid i.o.",
      "target" : [{
        "code" : "R03BB01",
        "display" : "ipratropium bromide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1603im",
      "display" : "Ipratropiumbromid i.m.",
      "target" : [{
        "code" : "R03BB01",
        "display" : "ipratropium bromide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1603sc",
      "display" : "Ipratropiumbromid s.c.",
      "target" : [{
        "code" : "R03BB01",
        "display" : "ipratropium bromide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1603ih",
      "display" : "Ipratropiumbromid inhalativ",
      "target" : [{
        "code" : "R03BB01",
        "display" : "ipratropium bromide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1604iv",
      "display" : "Theophyllin i.v.",
      "target" : [{
        "code" : "R03DA04",
        "display" : "theophylline",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1604io",
      "display" : "Theophyllin i.o.",
      "target" : [{
        "code" : "R03DA04",
        "display" : "theophylline",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1604po",
      "display" : "Theophyllin oral",
      "target" : [{
        "code" : "R03DA04",
        "display" : "theophylline",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1697xx",
      "display" : "vorbehandelt mit Brochodilatantien (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "R03",
        "display" : "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1698iv",
      "display" : "sonstiges Bronchodilatans i.v.",
      "target" : [{
        "code" : "R03",
        "display" : "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1698io",
      "display" : "sonstiges Bronchodilatans i.o.",
      "target" : [{
        "code" : "R03",
        "display" : "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1698im",
      "display" : "sonstiges Bronchodilatans i.m.",
      "target" : [{
        "code" : "R03",
        "display" : "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1698sc",
      "display" : "sonstiges Bronchodilatans s.c.",
      "target" : [{
        "code" : "R03",
        "display" : "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1698nl",
      "display" : "sonstiges Bronchodilatans nasal",
      "target" : [{
        "code" : "R03",
        "display" : "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1698ih",
      "display" : "sonstiges Bronchodilatans inhalativ",
      "target" : [{
        "code" : "R03",
        "display" : "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1698po",
      "display" : "sonstiges Bronchodilatans oral",
      "target" : [{
        "code" : "R03",
        "display" : "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1698sl",
      "display" : "sonstiges Bronchodilatans sublingual/bukkal",
      "target" : [{
        "code" : "R03",
        "display" : "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1698rl",
      "display" : "sonstiges Bronchodilatans rektal",
      "target" : [{
        "code" : "R03",
        "display" : "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1698td",
      "display" : "sonstiges Bronchodilatans transdermal",
      "target" : [{
        "code" : "R03",
        "display" : "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1701iv",
      "display" : "Furosemid i.v.",
      "target" : [{
        "code" : "C03CA01",
        "display" : "furosemide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1701io",
      "display" : "Furosemid i.o.",
      "target" : [{
        "code" : "C03CA01",
        "display" : "furosemide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1797xx",
      "display" : "vorbehandelt mit Diuretika (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "C03",
        "display" : "DIURETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1798iv",
      "display" : "sonstiges Diuretikum i.v.",
      "target" : [{
        "code" : "C03",
        "display" : "DIURETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1798io",
      "display" : "sonstiges Diuretikum i.o.",
      "target" : [{
        "code" : "C03",
        "display" : "DIURETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1798im",
      "display" : "sonstiges Diuretikum i.m.",
      "target" : [{
        "code" : "C03",
        "display" : "DIURETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1798sc",
      "display" : "sonstiges Diuretikum s.c.",
      "target" : [{
        "code" : "C03",
        "display" : "DIURETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1798nl",
      "display" : "sonstiges Diuretikum nasal",
      "target" : [{
        "code" : "C03",
        "display" : "DIURETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1798ih",
      "display" : "sonstiges Diuretikum inhalativ",
      "target" : [{
        "code" : "C03",
        "display" : "DIURETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1798po",
      "display" : "sonstiges Diuretikum oral",
      "target" : [{
        "code" : "C03",
        "display" : "DIURETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1798sl",
      "display" : "sonstiges Diuretikum sublingual/bukkal",
      "target" : [{
        "code" : "C03",
        "display" : "DIURETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1798rl",
      "display" : "sonstiges Diuretikum rektal",
      "target" : [{
        "code" : "C03",
        "display" : "DIURETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1798td",
      "display" : "sonstiges Diuretikum transdermal",
      "target" : [{
        "code" : "C03",
        "display" : "DIURETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1801iv",
      "display" : "Epinephrin i.v.",
      "target" : [{
        "code" : "C01CA24",
        "display" : "epinephrine",
        "equivalence" : "wider",
        "comment" : "Inhalativ: R03AA01; sonstige Wege: C01CA24."
      }]
    },
    {
      "code" : "1801io",
      "display" : "Epinephrin i.o.",
      "target" : [{
        "code" : "C01CA24",
        "display" : "epinephrine",
        "equivalence" : "wider",
        "comment" : "Inhalativ: R03AA01; sonstige Wege: C01CA24."
      }]
    },
    {
      "code" : "1801im",
      "display" : "Epinephrin i.m.",
      "target" : [{
        "code" : "C01CA24",
        "display" : "epinephrine",
        "equivalence" : "wider",
        "comment" : "Inhalativ: R03AA01; sonstige Wege: C01CA24."
      }]
    },
    {
      "code" : "1801sc",
      "display" : "Epinephrin s.c.",
      "target" : [{
        "code" : "C01CA24",
        "display" : "epinephrine",
        "equivalence" : "wider",
        "comment" : "Inhalativ: R03AA01; sonstige Wege: C01CA24."
      }]
    },
    {
      "code" : "1801nl",
      "display" : "Epinephrin nasal",
      "target" : [{
        "code" : "C01CA24",
        "display" : "epinephrine",
        "equivalence" : "wider",
        "comment" : "Inhalativ: R03AA01; sonstige Wege: C01CA24."
      }]
    },
    {
      "code" : "1801ih",
      "display" : "Epinephrin inhalativ",
      "target" : [{
        "code" : "R03AA01",
        "display" : "epinephrine",
        "equivalence" : "wider",
        "comment" : "Inhalativ: R03AA01; sonstige Wege: C01CA24."
      }]
    },
    {
      "code" : "1802iv",
      "display" : "Norepinephrin i.v.",
      "target" : [{
        "code" : "C01CA03",
        "display" : "norepinephrine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1802io",
      "display" : "Norepinephrin i.o.",
      "target" : [{
        "code" : "C01CA03",
        "display" : "norepinephrine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1803iv",
      "display" : "Cafedrin/Theoadrenalin i.v.",
      "target" : [{
        "code" : "C01CA30",
        "display" : "combinations",
        "equivalence" : "wider",
        "comment" : "Akrinor ist die Fixkombination aus Cafedrin und Theodrenalin; ATC C01CA30 „combinations“."
      }]
    },
    {
      "code" : "1803io",
      "display" : "Cafedrin/Theoadrenalin i.o.",
      "target" : [{
        "code" : "C01CA30",
        "display" : "combinations",
        "equivalence" : "wider",
        "comment" : "Akrinor ist die Fixkombination aus Cafedrin und Theodrenalin; ATC C01CA30 „combinations“."
      }]
    },
    {
      "code" : "1804iv",
      "display" : "Dobutamin i.v.",
      "target" : [{
        "code" : "C01CA07",
        "display" : "dobutamine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1804io",
      "display" : "Dobutamin i.o.",
      "target" : [{
        "code" : "C01CA07",
        "display" : "dobutamine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1805iv",
      "display" : "Vasopressin i.v.",
      "target" : [{
        "code" : "H01BA01",
        "display" : "vasopressin (argipressin)",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1805io",
      "display" : "Vasopressin i.o.",
      "target" : [{
        "code" : "H01BA01",
        "display" : "vasopressin (argipressin)",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1897xx",
      "display" : "vorbehandelt mit Katecholaminen (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "C01CA",
        "display" : "Adrenergic and dopaminergic agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1898iv",
      "display" : "sonstige Katecholamine i.v.",
      "target" : [{
        "code" : "C01CA",
        "display" : "Adrenergic and dopaminergic agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1898io",
      "display" : "sonstige Katecholamine i.o.",
      "target" : [{
        "code" : "C01CA",
        "display" : "Adrenergic and dopaminergic agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1898im",
      "display" : "sonstige Katecholamine i.m.",
      "target" : [{
        "code" : "C01CA",
        "display" : "Adrenergic and dopaminergic agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1898sc",
      "display" : "sonstige Katecholamine s.c.",
      "target" : [{
        "code" : "C01CA",
        "display" : "Adrenergic and dopaminergic agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1898nl",
      "display" : "sonstige Katecholamine nasal",
      "target" : [{
        "code" : "C01CA",
        "display" : "Adrenergic and dopaminergic agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1898ih",
      "display" : "sonstige Katecholamine inhalativ",
      "target" : [{
        "code" : "C01CA",
        "display" : "Adrenergic and dopaminergic agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1898po",
      "display" : "sonstige Katecholamine oral",
      "target" : [{
        "code" : "C01CA",
        "display" : "Adrenergic and dopaminergic agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1898sl",
      "display" : "sonstige Katecholamine sublingual/bukkal",
      "target" : [{
        "code" : "C01CA",
        "display" : "Adrenergic and dopaminergic agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1898rl",
      "display" : "sonstige Katecholamine rektal",
      "target" : [{
        "code" : "C01CA",
        "display" : "Adrenergic and dopaminergic agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1898td",
      "display" : "sonstige Katecholamine transdermal",
      "target" : [{
        "code" : "C01CA",
        "display" : "Adrenergic and dopaminergic agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1901iv",
      "display" : "Dexametason i.v.",
      "target" : [{
        "code" : "H02AB02",
        "display" : "dexamethasone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1901io",
      "display" : "Dexametason i.o.",
      "target" : [{
        "code" : "H02AB02",
        "display" : "dexamethasone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1901ih",
      "display" : "Dexametason inhalativ",
      "target" : [{
        "code" : "H02AB02",
        "display" : "dexamethasone",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1902iv",
      "display" : "Methyl-/Prednisolon i.v.",
      "target" : [{
        "code" : "H02AB04",
        "display" : "methylprednisolone",
        "equivalence" : "wider",
        "comment" : "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
      },
      {
        "code" : "H02AB06",
        "display" : "prednisolone",
        "equivalence" : "wider",
        "comment" : "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
      }]
    },
    {
      "code" : "1902io",
      "display" : "Methyl-/Prednisolon i.o.",
      "target" : [{
        "code" : "H02AB04",
        "display" : "methylprednisolone",
        "equivalence" : "wider",
        "comment" : "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
      },
      {
        "code" : "H02AB06",
        "display" : "prednisolone",
        "equivalence" : "wider",
        "comment" : "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
      }]
    },
    {
      "code" : "1902ih",
      "display" : "Methyl-/Prednisolon inhalativ",
      "target" : [{
        "code" : "H02AB04",
        "display" : "methylprednisolone",
        "equivalence" : "wider",
        "comment" : "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
      },
      {
        "code" : "H02AB06",
        "display" : "prednisolone",
        "equivalence" : "wider",
        "comment" : "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
      }]
    },
    {
      "code" : "1902rl",
      "display" : "Methyl-/Prednisolon rektal",
      "target" : [{
        "code" : "H02AB04",
        "display" : "methylprednisolone",
        "equivalence" : "wider",
        "comment" : "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
      },
      {
        "code" : "H02AB06",
        "display" : "prednisolone",
        "equivalence" : "wider",
        "comment" : "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
      }]
    },
    {
      "code" : "1997xx",
      "display" : "vorbehandelt mit Kortikosteroiden (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "H02",
        "display" : "CORTICOSTEROIDS FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1998iv",
      "display" : "sonstiges Corticoid i.v.",
      "target" : [{
        "code" : "H02",
        "display" : "CORTICOSTEROIDS FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1998io",
      "display" : "sonstiges Corticoid i.o.",
      "target" : [{
        "code" : "H02",
        "display" : "CORTICOSTEROIDS FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1998im",
      "display" : "sonstiges Corticoid i.m.",
      "target" : [{
        "code" : "H02",
        "display" : "CORTICOSTEROIDS FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1998sc",
      "display" : "sonstiges Corticoid s.c.",
      "target" : [{
        "code" : "H02",
        "display" : "CORTICOSTEROIDS FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1998nl",
      "display" : "sonstiges Corticoid nasal",
      "target" : [{
        "code" : "H02",
        "display" : "CORTICOSTEROIDS FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1998ih",
      "display" : "sonstiges Corticoid inhalativ",
      "target" : [{
        "code" : "H02",
        "display" : "CORTICOSTEROIDS FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1998po",
      "display" : "sonstiges Corticoid oral",
      "target" : [{
        "code" : "H02",
        "display" : "CORTICOSTEROIDS FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1998sl",
      "display" : "sonstiges Corticoid sublingual/bukkal",
      "target" : [{
        "code" : "H02",
        "display" : "CORTICOSTEROIDS FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1998rl",
      "display" : "sonstiges Corticoid rektal",
      "target" : [{
        "code" : "H02",
        "display" : "CORTICOSTEROIDS FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "1998td",
      "display" : "sonstiges Corticoid transdermal",
      "target" : [{
        "code" : "H02",
        "display" : "CORTICOSTEROIDS FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2001iv",
      "display" : "Suxamethonium i.v.",
      "target" : [{
        "code" : "M03AB01",
        "display" : "suxamethonium",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2001io",
      "display" : "Suxamethonium i.o.",
      "target" : [{
        "code" : "M03AB01",
        "display" : "suxamethonium",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2001im",
      "display" : "Suxamethonium i.m.",
      "target" : [{
        "code" : "M03AB01",
        "display" : "suxamethonium",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2002iv",
      "display" : "Rocuronium i.v.",
      "target" : [{
        "code" : "M03AC09",
        "display" : "rocuronium bromide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2002io",
      "display" : "Rocuronium i.o.",
      "target" : [{
        "code" : "M03AC09",
        "display" : "rocuronium bromide",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2097xx",
      "display" : "vorbehandelt mit Muskelrelaxantien (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "M03",
        "display" : "MUSCLE RELAXANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2098iv",
      "display" : "sonstiges Muskelrelaxans i.v.",
      "target" : [{
        "code" : "M03",
        "display" : "MUSCLE RELAXANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2098io",
      "display" : "sonstiges Muskelrelaxans i.o.",
      "target" : [{
        "code" : "M03",
        "display" : "MUSCLE RELAXANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2098im",
      "display" : "sonstiges Muskelrelaxans i.m.",
      "target" : [{
        "code" : "M03",
        "display" : "MUSCLE RELAXANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2098sc",
      "display" : "sonstiges Muskelrelaxans s.c.",
      "target" : [{
        "code" : "M03",
        "display" : "MUSCLE RELAXANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2098nl",
      "display" : "sonstiges Muskelrelaxans nasal",
      "target" : [{
        "code" : "M03",
        "display" : "MUSCLE RELAXANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2098ih",
      "display" : "sonstiges Muskelrelaxans inhalativ",
      "target" : [{
        "code" : "M03",
        "display" : "MUSCLE RELAXANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2098po",
      "display" : "sonstiges Muskelrelaxans oral",
      "target" : [{
        "code" : "M03",
        "display" : "MUSCLE RELAXANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2098sl",
      "display" : "sonstiges Muskelrelaxans sublingual/bukkal",
      "target" : [{
        "code" : "M03",
        "display" : "MUSCLE RELAXANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2098rl",
      "display" : "sonstiges Muskelrelaxans rektal",
      "target" : [{
        "code" : "M03",
        "display" : "MUSCLE RELAXANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2098td",
      "display" : "sonstiges Muskelrelaxans transdermal",
      "target" : [{
        "code" : "M03",
        "display" : "MUSCLE RELAXANTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2101iv",
      "display" : "Etomidat i.v.",
      "target" : [{
        "code" : "N01AX07",
        "display" : "etomidate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2101io",
      "display" : "Etomidat i.o.",
      "target" : [{
        "code" : "N01AX07",
        "display" : "etomidate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2102iv",
      "display" : "Propofol i.v.",
      "target" : [{
        "code" : "N01AX10",
        "display" : "propofol",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2102io",
      "display" : "Propofol i.o.",
      "target" : [{
        "code" : "N01AX10",
        "display" : "propofol",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2103iv",
      "display" : "Thiopental i.v.",
      "target" : [{
        "code" : "N01AF03",
        "display" : "thiopental",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2103io",
      "display" : "Thiopental i.o.",
      "target" : [{
        "code" : "N01AF03",
        "display" : "thiopental",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2197xx",
      "display" : "vorbehandelt mit Narkotika (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "N01",
        "display" : "ANESTHETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2198iv",
      "display" : "sonstiges Narkotikum i.v.",
      "target" : [{
        "code" : "N01",
        "display" : "ANESTHETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2198io",
      "display" : "sonstiges Narkotikum i.o.",
      "target" : [{
        "code" : "N01",
        "display" : "ANESTHETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2198im",
      "display" : "sonstiges Narkotikum i.m.",
      "target" : [{
        "code" : "N01",
        "display" : "ANESTHETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2198sc",
      "display" : "sonstiges Narkotikum s.c.",
      "target" : [{
        "code" : "N01",
        "display" : "ANESTHETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2198nl",
      "display" : "sonstiges Narkotikum nasal",
      "target" : [{
        "code" : "N01",
        "display" : "ANESTHETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2198ih",
      "display" : "sonstiges Narkotikum inhalativ",
      "target" : [{
        "code" : "N01",
        "display" : "ANESTHETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2198po",
      "display" : "sonstiges Narkotikum oral",
      "target" : [{
        "code" : "N01",
        "display" : "ANESTHETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2198sl",
      "display" : "sonstiges Narkotikum sublingual/bukkal",
      "target" : [{
        "code" : "N01",
        "display" : "ANESTHETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2198rl",
      "display" : "sonstiges Narkotikum rektal",
      "target" : [{
        "code" : "N01",
        "display" : "ANESTHETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2198td",
      "display" : "sonstiges Narkotikum transdermal",
      "target" : [{
        "code" : "N01",
        "display" : "ANESTHETICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2201iv",
      "display" : "Haloperidol i.v.",
      "target" : [{
        "code" : "N05AD01",
        "display" : "haloperidol",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2201io",
      "display" : "Haloperidol i.o.",
      "target" : [{
        "code" : "N05AD01",
        "display" : "haloperidol",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2201im",
      "display" : "Haloperidol i.m.",
      "target" : [{
        "code" : "N05AD01",
        "display" : "haloperidol",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2202iv",
      "display" : "Promethazin i.v.",
      "target" : [{
        "code" : "R06AD02",
        "display" : "promethazine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2202io",
      "display" : "Promethazin i.o.",
      "target" : [{
        "code" : "R06AD02",
        "display" : "promethazine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2202im",
      "display" : "Promethazin i.m.",
      "target" : [{
        "code" : "R06AD02",
        "display" : "promethazine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2297xx",
      "display" : "vorbehandelt mit Psychopharmaka (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "N05",
        "display" : "PSYCHOLEPTICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2298iv",
      "display" : "sonstige Psychopharmaka i.v.",
      "target" : [{
        "code" : "N05",
        "display" : "PSYCHOLEPTICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2298io",
      "display" : "sonstige Psychopharmaka i.o.",
      "target" : [{
        "code" : "N05",
        "display" : "PSYCHOLEPTICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2298im",
      "display" : "sonstige Psychopharmaka i.m.",
      "target" : [{
        "code" : "N05",
        "display" : "PSYCHOLEPTICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2298sc",
      "display" : "sonstige Psychopharmaka s.c.",
      "target" : [{
        "code" : "N05",
        "display" : "PSYCHOLEPTICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2298nl",
      "display" : "sonstige Psychopharmaka nasal",
      "target" : [{
        "code" : "N05",
        "display" : "PSYCHOLEPTICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2298ih",
      "display" : "sonstige Psychopharmaka inhalativ",
      "target" : [{
        "code" : "N05",
        "display" : "PSYCHOLEPTICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2298po",
      "display" : "sonstige Psychopharmaka oral",
      "target" : [{
        "code" : "N05",
        "display" : "PSYCHOLEPTICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2298sl",
      "display" : "sonstige Psychopharmaka sublingual/bukkal",
      "target" : [{
        "code" : "N05",
        "display" : "PSYCHOLEPTICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2298rl",
      "display" : "sonstige Psychopharmaka rektal",
      "target" : [{
        "code" : "N05",
        "display" : "PSYCHOLEPTICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2298td",
      "display" : "sonstige Psychopharmaka transdermal",
      "target" : [{
        "code" : "N05",
        "display" : "PSYCHOLEPTICS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2301iv",
      "display" : "UF Heparin i.v.",
      "target" : [{
        "code" : "B01AB01",
        "display" : "heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2301io",
      "display" : "UF Heparin i.o.",
      "target" : [{
        "code" : "B01AB01",
        "display" : "heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2301sc",
      "display" : "UF Heparin s.c.",
      "target" : [{
        "code" : "B01AB01",
        "display" : "heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2302sc",
      "display" : "NM Heparin s.c.",
      "target" : [{
        "code" : "B01AB",
        "display" : "Heparin group",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2397xx",
      "display" : "vorbehandelt mit Antikoagluanzien (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "B01",
        "display" : "ANTITHROMBOTIC AGENTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2398iv",
      "display" : "sonstige Antikoagulanzien i.v.",
      "target" : [{
        "code" : "B01",
        "display" : "ANTITHROMBOTIC AGENTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2398io",
      "display" : "sonstige Antikoagulanzien i.o.",
      "target" : [{
        "code" : "B01",
        "display" : "ANTITHROMBOTIC AGENTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2398im",
      "display" : "sonstige Antikoagulanzien i.m.",
      "target" : [{
        "code" : "B01",
        "display" : "ANTITHROMBOTIC AGENTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2398sc",
      "display" : "sonstige Antikoagulanzien s.c.",
      "target" : [{
        "code" : "B01",
        "display" : "ANTITHROMBOTIC AGENTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2398po",
      "display" : "sonstige Antikoagulanzien oral",
      "target" : [{
        "code" : "B01",
        "display" : "ANTITHROMBOTIC AGENTS",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2401iv",
      "display" : "Acetylsalicylsäure i.v.",
      "target" : [{
        "code" : "B01AC06",
        "display" : "acetylsalicylic acid",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2401io",
      "display" : "Acetylsalicylsäure i.o.",
      "target" : [{
        "code" : "B01AC06",
        "display" : "acetylsalicylic acid",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2401po",
      "display" : "Acetylsalicylsäure oral",
      "target" : [{
        "code" : "B01AC06",
        "display" : "acetylsalicylic acid",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2402iv",
      "display" : "Clopidogrel o.a. i.v.",
      "target" : [{
        "code" : "B01AC",
        "display" : "Platelet aggregation inhibitors excl. heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2402io",
      "display" : "Clopidogrel o.a. i.o.",
      "target" : [{
        "code" : "B01AC",
        "display" : "Platelet aggregation inhibitors excl. heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2402po",
      "display" : "Clopidogrel o.a. oral",
      "target" : [{
        "code" : "B01AC",
        "display" : "Platelet aggregation inhibitors excl. heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2497xx",
      "display" : "vorbehandelt mit TZ-Aggregationshemmern (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "B01AC",
        "display" : "Platelet aggregation inhibitors excl. heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2498iv",
      "display" : "sonstige TZ-Aggregationshemmer i.v.",
      "target" : [{
        "code" : "B01AC",
        "display" : "Platelet aggregation inhibitors excl. heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2498io",
      "display" : "sonstige TZ-Aggregationshemmer i.o.",
      "target" : [{
        "code" : "B01AC",
        "display" : "Platelet aggregation inhibitors excl. heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2498im",
      "display" : "sonstige TZ-Aggregationshemmer i.m.",
      "target" : [{
        "code" : "B01AC",
        "display" : "Platelet aggregation inhibitors excl. heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2498sc",
      "display" : "sonstige TZ-Aggregationshemmer s.c.",
      "target" : [{
        "code" : "B01AC",
        "display" : "Platelet aggregation inhibitors excl. heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2498po",
      "display" : "sonstige TZ-Aggregationshemmer oral",
      "target" : [{
        "code" : "B01AC",
        "display" : "Platelet aggregation inhibitors excl. heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2498sl",
      "display" : "sonstige TZ-Aggregationshemmer sublingual/bukkal",
      "target" : [{
        "code" : "B01AC",
        "display" : "Platelet aggregation inhibitors excl. heparin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2601iv",
      "display" : "Tenecteplase i.v.",
      "target" : [{
        "code" : "B01AD11",
        "display" : "tenecteplase",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2601io",
      "display" : "Tenecteplase i.o.",
      "target" : [{
        "code" : "B01AD11",
        "display" : "tenecteplase",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2602iv",
      "display" : "Alteplase i.v.",
      "target" : [{
        "code" : "B01AD02",
        "display" : "alteplase",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2602io",
      "display" : "Alteplase i.o.",
      "target" : [{
        "code" : "B01AD02",
        "display" : "alteplase",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2603iv",
      "display" : "Reteplase i.v.",
      "target" : [{
        "code" : "B01AD07",
        "display" : "reteplase",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2603io",
      "display" : "Reteplase i.o.",
      "target" : [{
        "code" : "B01AD07",
        "display" : "reteplase",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2697xx",
      "display" : "vorbehandelt mit sonstigen Thrombolytika (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "B01AD",
        "display" : "Enzymes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2698iv",
      "display" : "sonstiges Thrombolytikum i.v.",
      "target" : [{
        "code" : "B01AD",
        "display" : "Enzymes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2698io",
      "display" : "sonstiges Thrombolytikum i.o.",
      "target" : [{
        "code" : "B01AD",
        "display" : "Enzymes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2698im",
      "display" : "sonstiges Thrombolytikum i.m.",
      "target" : [{
        "code" : "B01AD",
        "display" : "Enzymes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2698sc",
      "display" : "sonstiges Thrombolytikum s.c.",
      "target" : [{
        "code" : "B01AD",
        "display" : "Enzymes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2501iv",
      "display" : "Glukose i.v.",
      "target" : [{
        "code" : "B05CX01",
        "display" : "glucose",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2501io",
      "display" : "Glukose i.o.",
      "target" : [{
        "code" : "B05CX01",
        "display" : "glucose",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2501po",
      "display" : "Glukose oral",
      "target" : [{
        "code" : "B05CX01",
        "display" : "glucose",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2502iv",
      "display" : "H1 Blocker (z.B. Dimetinden) i.v.",
      "target" : [{
        "code" : "R06",
        "display" : "ANTIHISTAMINES FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2502io",
      "display" : "H1 Blocker (z.B. Dimetinden) i.o.",
      "target" : [{
        "code" : "R06",
        "display" : "ANTIHISTAMINES FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2502po",
      "display" : "H1 Blocker (z.B. Dimetinden) oral",
      "target" : [{
        "code" : "R06",
        "display" : "ANTIHISTAMINES FOR SYSTEMIC USE",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2503iv",
      "display" : "H2 Blocker (z.B. Ranitidin) i.v.",
      "target" : [{
        "code" : "A02BA",
        "display" : "H2-receptor antagonists",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2503io",
      "display" : "H2 Blocker (z.B. Ranitidin) i.o.",
      "target" : [{
        "code" : "A02BA",
        "display" : "H2-receptor antagonists",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2503po",
      "display" : "H2 Blocker (z.B. Ranitidin) oral",
      "target" : [{
        "code" : "A02BA",
        "display" : "H2-receptor antagonists",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2504iv",
      "display" : "Butylscopolamin i.v.",
      "target" : [{
        "code" : "A03BB01",
        "display" : "butylscopolamine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2504io",
      "display" : "Butylscopolamin i.o.",
      "target" : [{
        "code" : "A03BB01",
        "display" : "butylscopolamine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2504po",
      "display" : "Butylscopolamin oral",
      "target" : [{
        "code" : "A03BB01",
        "display" : "butylscopolamine",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2505iv",
      "display" : "Antibiotikum (z. B. Ceftriaxon) i.v.",
      "target" : [{
        "code" : "J01",
        "display" : "ANTIBACTERIALS FOR SYSTEMIC USE",
        "equivalence" : "wider",
        "comment" : "ATC J01 als Sammelgruppe für systemische Antibiotika."
      }]
    },
    {
      "code" : "2505io",
      "display" : "Antibiotikum (z. B. Ceftriaxon) i.o.",
      "target" : [{
        "code" : "J01",
        "display" : "ANTIBACTERIALS FOR SYSTEMIC USE",
        "equivalence" : "wider",
        "comment" : "ATC J01 als Sammelgruppe für systemische Antibiotika."
      }]
    },
    {
      "code" : "2505po",
      "display" : "Antibiotikum (z. B. Ceftriaxon) oral",
      "target" : [{
        "code" : "J01",
        "display" : "ANTIBACTERIALS FOR SYSTEMIC USE",
        "equivalence" : "wider",
        "comment" : "ATC J01 als Sammelgruppe für systemische Antibiotika."
      }]
    },
    {
      "code" : "2506iv",
      "display" : "Biperiden i.v.",
      "target" : [{
        "code" : "N04AA02",
        "display" : "biperiden",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2506io",
      "display" : "Biperiden i.o.",
      "target" : [{
        "code" : "N04AA02",
        "display" : "biperiden",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2506po",
      "display" : "Biperiden oral",
      "target" : [{
        "code" : "N04AA02",
        "display" : "biperiden",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2507iv",
      "display" : "Oxytocin i.v.",
      "target" : [{
        "code" : "H01BB02",
        "display" : "oxytocin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2507io",
      "display" : "Oxytocin i.o.",
      "target" : [{
        "code" : "H01BB02",
        "display" : "oxytocin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2507nl",
      "display" : "Oxytocin nasal",
      "target" : [{
        "code" : "H01BB02",
        "display" : "oxytocin",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2508iv",
      "display" : "Fenoterol (als Tokolytikum) i.v.",
      "target" : [{
        "code" : "G02CA03",
        "display" : "fenoterol",
        "equivalence" : "wider",
        "comment" : "Fenoterol als Tokolytikum: G02CA03; inhalative Anwendung wäre R03AC04."
      }]
    },
    {
      "code" : "2508io",
      "display" : "Fenoterol (als Tokolytikum) i.o.",
      "target" : [{
        "code" : "G02CA03",
        "display" : "fenoterol",
        "equivalence" : "wider",
        "comment" : "Fenoterol als Tokolytikum: G02CA03; inhalative Anwendung wäre R03AC04."
      }]
    },
    {
      "code" : "2508ih",
      "display" : "Fenoterol (als Tokolytikum) inhalativ",
      "target" : [{
        "code" : "G02CA03",
        "display" : "fenoterol",
        "equivalence" : "wider",
        "comment" : "Fenoterol als Tokolytikum: G02CA03; inhalative Anwendung wäre R03AC04."
      }]
    },
    {
      "code" : "2509iv",
      "display" : "Kaliumchlorid i.v.",
      "target" : [{
        "code" : "B05XA01",
        "display" : "potassium chloride",
        "equivalence" : "wider",
        "comment" : "Intraossär/intravenös: B05XA01; oral: A12BA01."
      }]
    },
    {
      "code" : "2509io",
      "display" : "Kaliumchlorid i.o.",
      "target" : [{
        "code" : "B05XA01",
        "display" : "potassium chloride",
        "equivalence" : "wider",
        "comment" : "Intraossär/intravenös: B05XA01; oral: A12BA01."
      }]
    },
    {
      "code" : "2509po",
      "display" : "Kaliumchlorid oral",
      "target" : [{
        "code" : "A12BA01",
        "display" : "potassium chloride",
        "equivalence" : "wider",
        "comment" : "Intraossär/intravenös: B05XA01; oral: A12BA01."
      }]
    },
    {
      "code" : "2510iv",
      "display" : "Calciumgluconat i.v.",
      "target" : [{
        "code" : "B05XA19",
        "display" : "calcium gluconate",
        "equivalence" : "wider",
        "comment" : "Intraossär/intravenös: B05XA19; transdermal: A12AA03."
      }]
    },
    {
      "code" : "2510io",
      "display" : "Calciumgluconat i.o.",
      "target" : [{
        "code" : "B05XA19",
        "display" : "calcium gluconate",
        "equivalence" : "wider",
        "comment" : "Intraossär/intravenös: B05XA19; transdermal: A12AA03."
      }]
    },
    {
      "code" : "2510td",
      "display" : "Calciumgluconat transdermal",
      "target" : [{
        "code" : "A12AA03",
        "display" : "calcium gluconate",
        "equivalence" : "wider",
        "comment" : "Intraossär/intravenös: B05XA19; transdermal: A12AA03."
      }]
    },
    {
      "code" : "2511iv",
      "display" : "Magnesiumsulfat i.v.",
      "target" : [{
        "code" : "B05XA05",
        "display" : "magnesium sulfate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2511io",
      "display" : "Magnesiumsulfat i.o.",
      "target" : [{
        "code" : "B05XA05",
        "display" : "magnesium sulfate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2512iv",
      "display" : "Insulin i.v.",
      "target" : [{
        "code" : "A10AB",
        "display" : "Insulins and analogues for injection, fast-acting",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2512io",
      "display" : "Insulin i.o.",
      "target" : [{
        "code" : "A10AB",
        "display" : "Insulins and analogues for injection, fast-acting",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2512sc",
      "display" : "Insulin s.c.",
      "target" : [{
        "code" : "A10AB",
        "display" : "Insulins and analogues for injection, fast-acting",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2513iv",
      "display" : "Tranexamsäure i.v.",
      "target" : [{
        "code" : "B02AA02",
        "display" : "tranexamic acid",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2513io",
      "display" : "Tranexamsäure i.o.",
      "target" : [{
        "code" : "B02AA02",
        "display" : "tranexamic acid",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2513nl",
      "display" : "Tranexamsäure nasal",
      "target" : [{
        "code" : "B02AA02",
        "display" : "tranexamic acid",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2514iv",
      "display" : "Natriumhydrogencarbonat i.v.",
      "target" : [{
        "code" : "B05XA02",
        "display" : "sodium bicarbonate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2514io",
      "display" : "Natriumhydrogencarbonat i.o.",
      "target" : [{
        "code" : "B05XA02",
        "display" : "sodium bicarbonate",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2515iv",
      "display" : "Erythrozytenkonzentrat i.v.",
      "target" : [{
        "code" : "B05AX01",
        "display" : "erythrocytes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2515io",
      "display" : "Erythrozytenkonzentrat i.o.",
      "target" : [{
        "code" : "B05AX01",
        "display" : "erythrocytes",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2516iv",
      "display" : "FFP i.v.",
      "target" : [{
        "code" : "B05AX03",
        "display" : "blood plasma",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2516io",
      "display" : "FFP i.o.",
      "target" : [{
        "code" : "B05AX03",
        "display" : "blood plasma",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2517iv",
      "display" : "PPSB i.v.",
      "target" : [{
        "code" : "B02BD01",
        "display" : "coagulation factor IX, II, VII and X in combination",
        "equivalence" : "wider",
        "comment" : "PPSB als Prothrombinkomplex: B02BD01."
      }]
    },
    {
      "code" : "2517io",
      "display" : "PPSB i.o.",
      "target" : [{
        "code" : "B02BD01",
        "display" : "coagulation factor IX, II, VII and X in combination",
        "equivalence" : "wider",
        "comment" : "PPSB als Prothrombinkomplex: B02BD01."
      }]
    },
    {
      "code" : "2518iv",
      "display" : "Fibronogen i.v.",
      "target" : [{
        "code" : "B02BB01",
        "display" : "fibrinogen, human",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2518io",
      "display" : "Fibronogen i.o.",
      "target" : [{
        "code" : "B02BB01",
        "display" : "fibrinogen, human",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2519iv",
      "display" : "Lyoplasma i.v.",
      "target" : [{
        "code" : "B05AX03",
        "display" : "blood plasma",
        "equivalence" : "wider",
        "comment" : "Lyoplasma als Humanplasma: B05AX03."
      }]
    },
    {
      "code" : "2519io",
      "display" : "Lyoplasma i.o.",
      "target" : [{
        "code" : "B05AX03",
        "display" : "blood plasma",
        "equivalence" : "wider",
        "comment" : "Lyoplasma als Humanplasma: B05AX03."
      }]
    },
    {
      "code" : "2520iv",
      "display" : "Thiamin i.v.",
      "target" : [{
        "code" : "A11DA01",
        "display" : "thiamine (vit B1)",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2520io",
      "display" : "Thiamin i.o.",
      "target" : [{
        "code" : "A11DA01",
        "display" : "thiamine (vit B1)",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2521po",
      "display" : "Simethicon oral",
      "target" : [{
        "code" : "A03AX13",
        "display" : "silicones",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2522nl",
      "display" : "abschwellende Nasentropfen (z.B. Xylometazolin) nasal",
      "target" : [{
        "code" : "R01AA",
        "display" : "Sympathomimetics, plain",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "2597xx",
      "display" : "vorbehandelt mit sonstigen Medikamenten (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "V03",
        "display" : "ALL OTHER THERAPEUTIC PRODUCTS",
        "equivalence" : "wider",
        "comment" : "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
      }]
    },
    {
      "code" : "2598iv",
      "display" : "sonstige Medikamente i.v.",
      "target" : [{
        "code" : "V03",
        "display" : "ALL OTHER THERAPEUTIC PRODUCTS",
        "equivalence" : "wider",
        "comment" : "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
      }]
    },
    {
      "code" : "2598io",
      "display" : "sonstige Medikamente i.o.",
      "target" : [{
        "code" : "V03",
        "display" : "ALL OTHER THERAPEUTIC PRODUCTS",
        "equivalence" : "wider",
        "comment" : "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
      }]
    },
    {
      "code" : "2598im",
      "display" : "sonstige Medikamente i.m.",
      "target" : [{
        "code" : "V03",
        "display" : "ALL OTHER THERAPEUTIC PRODUCTS",
        "equivalence" : "wider",
        "comment" : "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
      }]
    },
    {
      "code" : "2598sc",
      "display" : "sonstige Medikamente s.c.",
      "target" : [{
        "code" : "V03",
        "display" : "ALL OTHER THERAPEUTIC PRODUCTS",
        "equivalence" : "wider",
        "comment" : "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
      }]
    },
    {
      "code" : "2598nl",
      "display" : "sonstige Medikamente nasal",
      "target" : [{
        "code" : "V03",
        "display" : "ALL OTHER THERAPEUTIC PRODUCTS",
        "equivalence" : "wider",
        "comment" : "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
      }]
    },
    {
      "code" : "2598ih",
      "display" : "sonstige Medikamente inhalativ",
      "target" : [{
        "code" : "V03",
        "display" : "ALL OTHER THERAPEUTIC PRODUCTS",
        "equivalence" : "wider",
        "comment" : "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
      }]
    },
    {
      "code" : "2598po",
      "display" : "sonstige Medikamente oral",
      "target" : [{
        "code" : "V03",
        "display" : "ALL OTHER THERAPEUTIC PRODUCTS",
        "equivalence" : "wider",
        "comment" : "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
      }]
    },
    {
      "code" : "2598sl",
      "display" : "sonstige Medikamente sublingual/bukkal",
      "target" : [{
        "code" : "V03",
        "display" : "ALL OTHER THERAPEUTIC PRODUCTS",
        "equivalence" : "wider",
        "comment" : "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
      }]
    },
    {
      "code" : "2598rl",
      "display" : "sonstige Medikamente rektal",
      "target" : [{
        "code" : "V03",
        "display" : "ALL OTHER THERAPEUTIC PRODUCTS",
        "equivalence" : "wider",
        "comment" : "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
      }]
    },
    {
      "code" : "2598td",
      "display" : "sonstige Medikamente transdermal",
      "target" : [{
        "code" : "V03",
        "display" : "ALL OTHER THERAPEUTIC PRODUCTS",
        "equivalence" : "wider",
        "comment" : "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen",
    "target" : "http://fhir.de/CodeSystem/bfarm/atc",
    "element" : [{
      "code" : "999999",
      "display" : "keine Infusion",
      "target" : [{
        "equivalence" : "unmatched",
        "comment" : "Kein Medikament, daher kein Ziel."
      }]
    },
    {
      "code" : "3001iv",
      "display" : "Isotone Kochsalzlösung i.v.",
      "target" : [{
        "code" : "B05XA03",
        "display" : "sodium chloride",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "3001io",
      "display" : "Isotone Kochsalzlösung i.o.",
      "target" : [{
        "code" : "B05XA03",
        "display" : "sodium chloride",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "3001sc",
      "display" : "Isotone Kochsalzlösung s.c.",
      "target" : [{
        "code" : "B05XA03",
        "display" : "sodium chloride",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "3002iv",
      "display" : "Vollelektrolytlösung i.v.",
      "target" : [{
        "code" : "B05BB01",
        "display" : "electrolytes",
        "equivalence" : "wider",
        "comment" : "Vollelektrolytlösung: B05BB01."
      }]
    },
    {
      "code" : "3002io",
      "display" : "Vollelektrolytlösung i.o.",
      "target" : [{
        "code" : "B05BB01",
        "display" : "electrolytes",
        "equivalence" : "wider",
        "comment" : "Vollelektrolytlösung: B05BB01."
      }]
    },
    {
      "code" : "3002sc",
      "display" : "Vollelektrolytlösung s.c.",
      "target" : [{
        "code" : "B05BB01",
        "display" : "electrolytes",
        "equivalence" : "wider",
        "comment" : "Vollelektrolytlösung: B05BB01."
      }]
    },
    {
      "code" : "3097xx",
      "display" : "vorbehandelt mit Kristalloid (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "B05BB",
        "display" : "Solutions affecting the electrolyte balance",
        "equivalence" : "wider",
        "comment" : "ATC B05BB als Sammelgruppe für Elektrolytlösungen."
      }]
    },
    {
      "code" : "3098iv",
      "display" : "sonstiges Kristalloid i.v.",
      "target" : [{
        "code" : "B05BB",
        "display" : "Solutions affecting the electrolyte balance",
        "equivalence" : "wider",
        "comment" : "ATC B05BB als Sammelgruppe für Elektrolytlösungen."
      }]
    },
    {
      "code" : "3098io",
      "display" : "sonstiges Kristalloid i.o.",
      "target" : [{
        "code" : "B05BB",
        "display" : "Solutions affecting the electrolyte balance",
        "equivalence" : "wider",
        "comment" : "ATC B05BB als Sammelgruppe für Elektrolytlösungen."
      }]
    },
    {
      "code" : "3098sc",
      "display" : "sonstiges Kristalloid s.c.",
      "target" : [{
        "code" : "B05BB",
        "display" : "Solutions affecting the electrolyte balance",
        "equivalence" : "wider",
        "comment" : "ATC B05BB als Sammelgruppe für Elektrolytlösungen."
      }]
    },
    {
      "code" : "3101iv",
      "display" : "HÄS i.v.",
      "target" : [{
        "code" : "B05AA07",
        "display" : "hydroxyethylstarch",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "3101io",
      "display" : "HÄS i.o.",
      "target" : [{
        "code" : "B05AA07",
        "display" : "hydroxyethylstarch",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "3102iv",
      "display" : "SVR/Hyperosmol. NaCl i.v.",
      "target" : [{
        "code" : "B05XA03",
        "display" : "sodium chloride",
        "equivalence" : "wider",
        "comment" : "SVR/hyperosmolares NaCl: B05XA03."
      }]
    },
    {
      "code" : "3102io",
      "display" : "SVR/Hyperosmol. NaCl i.o.",
      "target" : [{
        "code" : "B05XA03",
        "display" : "sodium chloride",
        "equivalence" : "wider",
        "comment" : "SVR/hyperosmolares NaCl: B05XA03."
      }]
    },
    {
      "code" : "3103iv",
      "display" : "Gelatine i.v.",
      "target" : [{
        "code" : "B05AA06",
        "display" : "gelatin agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "3103io",
      "display" : "Gelatine i.o.",
      "target" : [{
        "code" : "B05AA06",
        "display" : "gelatin agents",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "3197xx",
      "display" : "vorbehandelt mit Kolloid (sämtliche Applikationsformen)",
      "target" : [{
        "code" : "B05AA",
        "display" : "Blood substitutes and plasma protein fractions",
        "equivalence" : "wider",
        "comment" : "ATC B05AA als Sammelgruppe für Kolloide."
      }]
    },
    {
      "code" : "3198iv",
      "display" : "sonstige i.v.",
      "target" : [{
        "code" : "B05",
        "display" : "BLOOD SUBSTITUTES AND PERFUSION SOLUTIONS",
        "equivalence" : "wider",
        "comment" : "Sonstige spezielle Infusion: B05."
      }]
    },
    {
      "code" : "3198io",
      "display" : "sonstige i.o.",
      "target" : [{
        "code" : "B05",
        "display" : "BLOOD SUBSTITUTES AND PERFUSION SOLUTIONS",
        "equivalence" : "wider",
        "comment" : "Sonstige spezielle Infusion: B05."
      }]
    },
    {
      "code" : "3198sc",
      "display" : "sonstige s.c.",
      "target" : [{
        "code" : "B05",
        "display" : "BLOOD SUBSTITUTES AND PERFUSION SOLUTIONS",
        "equivalence" : "wider",
        "comment" : "Sonstige spezielle Infusion: B05. Aus den übrigen Codes desselben Wirkstoffs abgeleitet."
      }]
    }]
  }]
}

```
