#!/usr/bin/env python3
"""Prueft das Modul aktin-sm-prae-medikation ueber das Hauptskript (VA-42): Dosis und Infusionsmenge (dosage.dose), Zeitbezug der Gabe,
Zuordnung der Menge zur Untergruppe, Vorbehandlung, Negativaussage.
Aufruf: python3 medikation_tests.py --base <translationstests> --maps <input/maps> --conceptmaps <Ordner mit ConceptMap-*.json> --jar <fml-runtime.jar> [--extra-cp <Ordner>] [--work <Ordner>]
Die Eingaben entstehen aus Storyboard 2: die Gruppe MedikamentoeseTherapie wird ersetzt, die uebrigen Angaben bleiben.
PASS ist bestanden, FAIL ein Fehler, ABW ein bekanntes, nicht gewolltes Verhalten, das ausdruecklich geprueft wird."""
import argparse, concurrent.futures, copy, json, os, subprocess, sys, tempfile
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from linkids import lid

MAIN = "http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung"
UCUM = "http://unitsofmeasure.org"
CS_MED = "http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente"
CS_INF = "http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen"
DAR = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
passed, failed, abw = [], [], []


def check(name, ok, detail=""):
    (passed if ok else failed).append(name)
    print(("PASS  " if ok else "FAIL  ") + name + ("" if ok else f"   [{detail}]"))


def bekannt(name, ist_bekannt, ok, detail=""):
    """ist_bekannt: das nicht gewollte Verhalten ist eingetreten. ok: das gewollte Verhalten ist eingetreten."""
    if ok: check(name, True)
    elif ist_bekannt: abw.append(name); print(f"ABW   {name}   [{detail}]")
    else: check(name, False, detail)


# Anzeigenamen wie im CodeSystem, sonst meldet der Validator einen falschen Anzeigenamen
ANZEIGE = {"1001iv": "Fentanyl i.v.", "3002iv": "Vollelektrolytlösung i.v.", "1097xx": "vorbehandelt mit Analgetika (sämtliche Applikationsformen)"}

def gabe(art, code, angabe=None, display=None):
    """art: med, inf oder pre. angabe None: das Feld fuer Dosis oder Menge fehlt."""
    med = art in ("med", "pre")
    system = CS_MED if med else CS_INF
    feld = "Medikamentengabe" if med else "Infusionsgabe"
    eintrag = "MedikamentengabeEintrag" if med else "InfusionsgabeEintrag"
    items = [{"linkId": feld, "answer": [{"valueCoding": {"system": system, "code": code, "display": display or ANZEIGE.get(code, code)}}]}]
    if angabe is not None:
        items.append({"linkId": "MedikamentengabeDosis" if med else "InfusionsgabeMenge", "answer": [{"valueString": angabe}]})
    return {"linkId": eintrag, "item": items}


def mit_gaben(sb, gaben, ohne_zeit=()):
    q = copy.deepcopy(sb)
    q["item"] = [i for i in q["item"] if i["linkId"] != "MedikamentoeseTherapie"]
    if gaben: q["item"].append({"linkId": "MedikamentoeseTherapie", "item": gaben})
    for g in q["item"]:
        if g["linkId"] == "ZeitenEinsatzablauf":
            g["item"] = [f for f in g["item"] if f["linkId"] not in ohne_zeit]
    return q


def run(a, name, q, wd):
    qp, op, rp = (os.path.join(wd, f"{name}.{x}") for x in ("qr.json", "out.json", "rep.json"))
    json.dump(q, open(qp, "w", encoding="utf-8"), ensure_ascii=False)
    cp = subprocess.run(["java", "-cp", (a.extra_cp + os.pathsep if a.extra_cp else "") + a.jar, "org.example.fmlrt.Main", "transform", "--map", MAIN,
                         "--source", qp, "--resources", a.maps, "--resources", a.conceptmaps, "--out", op, "--report", rp],
                        capture_output=True, text=True, timeout=300)
    out = json.load(open(op, encoding="utf-8")) if os.path.exists(op) else None
    rep = json.load(open(rp, encoding="utf-8")) if os.path.exists(rp) else None
    iss = [(i.get("details", {}).get("text"), i["severity"]) for i in (rep or {}).get("issue", []) if i.get("diagnostics") != "No issues."]
    texte = [i.get("diagnostics", "") for i in (rep or {}).get("issue", []) if i.get("diagnostics") != "No issues."]
    return {"rc": cp.returncode, "out": out, "issues": iss, "texte": texte, "err": cp.stderr[-400:]}


def res(r, typ):
    return [e["resource"] for e in (r["out"] or {}).get("entry", []) if e["resource"]["resourceType"] == typ]


def dose(g):
    d = (g.get("dosage") or {}).get("dose") or {}
    return d


def dose_ok(g, wert, code, unit):
    d = dose(g)
    return d.get("value") == wert and d.get("code") == code and d.get("unit") == unit and d.get("system") == UCUM and not d.get("extension")


def dose_unbekannt(g):
    d = dose(g)
    return "value" not in d and any(e.get("url") == DAR and e.get("valueCode") == "unknown" for e in d.get("extension", []))


def sections(r):
    c = res(r, "Composition")
    return {s["title"]: len(s.get("entry", [])) for s in c[0].get("section", [])} if c else {}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--base", required=True); ap.add_argument("--maps", required=True); ap.add_argument("--conceptmaps", required=True)
    ap.add_argument("--jar", required=True); ap.add_argument("--extra-cp", default=""); ap.add_argument("--work", default="")
    a = ap.parse_args()
    wd = a.work or tempfile.mkdtemp(prefix="medikation_"); os.makedirs(wd, exist_ok=True)
    sb = json.load(open(os.path.join(a.base, "aktin-sm-prae-episodenzusammenfassung", "input", "QuestionnaireResponse-storyboard2.json"), encoding="utf-8"))
    zeit = {f["linkId"]: f["answer"][0]["valueDateTime"] for g in sb["item"] if g["linkId"] == "ZeitenEinsatzablauf" for f in g["item"] if "answer" in f and "valueDateTime" in f["answer"][0]}
    beginn, ende, authored = zeit["ZeitAlarm"], zeit["ZeitUebergabePatient"], sb["authored"]

    C = {}
    for n, t in {"ml": "500 ml", "ml-kompakt": "500ml", "ml-gross": "500 mL", "ml-versal": "500 ML"}.items(): C["inf-" + n] = [gabe("inf", "3002iv", t)]
    C["inf-dezimal-komma"] = [gabe("inf", "3002iv", "0,5 ml")]
    C["med-mg-komma"] = [gabe("med", "1001iv", "0,1 mg")]
    C["med-mg-punkt"] = [gabe("med", "1001iv", "0.1 mg")]
    C["med-g"] = [gabe("med", "1001iv", "2 g")]
    for n, t in {"mikro": "100 µg", "ug": "100 ug", "mcg": "100 mcg"}.items(): C["med-" + n] = [gabe("med", "1001iv", t)]
    C["med-text"] = [gabe("med", "1001iv", "eine Ampulle")]
    C["med-ohne-zahl"] = [gabe("med", "1001iv", "mg")]
    C["med-ohne-einheit"] = [gabe("med", "1001iv", "5")]
    C["med-andere-einheit"] = [gabe("med", "1001iv", "5 Tabletten")]
    C["med-ohne-angabe"] = [gabe("med", "1001iv", None)]
    C["inf-ohne-angabe"] = [gabe("inf", "3002iv", None)]
    C["med-tausenderpunkt"] = [gabe("med", "1001iv", "1.000 ml")]
    # Mehrdeutige Zahlen (Punkt oder Komma vor genau drei Ziffern, nicht nach einer einzelnen Null) gelten seit I-006 als nicht lesbar mit eigener Meldung
    AMB = {"amb-1000-ml": ("med", "1001iv", "1.000 ml"), "amb-1250-g": ("med", "1001iv", "1,250 g"), "amb-1000komma5": ("inf", "3002iv", "1.000,5 ml"),
           "amb-00125-mg": ("med", "1001iv", "00,125 mg"), "amb-2500-ml": ("inf", "3002iv", "2.500 ml")}
    for n, (art, code, t) in AMB.items(): C[n] = [gabe(art, code, t)]
    # Eindeutige Zahlen mit Punkt oder Komma bleiben lesbar
    EIND = {"eind-1000": ("inf", "3002iv", "1000 ml", 1000, "mL", "ml"), "eind-1punkt5": ("inf", "3002iv", "1.5 ml", 1.5, "mL", "ml"),
            "eind-0komma25": ("med", "1001iv", "0,25 mg", 0.25, "mg", "mg"), "eind-12komma50": ("med", "1001iv", "12,50 mg", 12.5, "mg", "mg"),
            "eind-10": ("med", "1001iv", "10 mg", 10, "mg", "mg"),
            # seit I-007 (VI-33): eine Null vor dem Trenner macht die Zahl eindeutig
            "eind-0125-mg": ("med", "1001iv", "0,125 mg", 0.125, "mg", "mg"), "eind-0250-ml": ("inf", "3002iv", "0.250 ml", 0.25, "mL", "ml")}
    for n, (art, code, t, *_r) in EIND.items(): C[n] = [gabe(art, code, t)]
    C["ueber-zwei-stellen"] = [gabe("inf", "3002iv", "1,5000 ml")]
    C["med-negativ"] = [gabe("med", "1001iv", "-5 mg")]
    C["zwei-gaben"] = [gabe("med", "1001iv", "0,1 mg"), gabe("inf", "3002iv", "250 ml")]
    C["zwei-gleiche-codes"] = [gabe("med", "1001iv", "0,1 mg"), gabe("med", "1001iv", "0,2 mg")]
    C["vorbehandlung"] = [gabe("pre", "1097xx", None)]
    C["vorbehandlung-und-gabe"] = [gabe("pre", "1097xx", None), gabe("med", "1001iv", "0,1 mg")]
    C["negativ-med"] = [gabe("med", "999999", None)]
    C["negativ-inf"] = [gabe("inf", "999999", None)]
    C["negativ-und-gabe"] = [gabe("med", "999999", None), gabe("med", "1001iv", "0,1 mg")]
    Q = {n: mit_gaben(sb, g) for n, g in C.items()}
    Q["zeit-beide"] = mit_gaben(sb, [gabe("med", "1001iv", "0,1 mg")])
    Q["zeit-ohne-uebergabe"] = mit_gaben(sb, [gabe("med", "1001iv", "0,1 mg")], ohne_zeit=("ZeitUebergabePatient",))
    Q["zeit-ohne-alarm"] = mit_gaben(sb, [gabe("med", "1001iv", "0,1 mg")], ohne_zeit=("ZeitAlarm",))
    Q["zeit-ohne-beide"] = mit_gaben(sb, [gabe("med", "1001iv", "0,1 mg")], ohne_zeit=("ZeitAlarm", "ZeitUebergabePatient"))

    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        futs = {n: pool.submit(run, a, n, q, wd) for n, q in Q.items()}
        R = {n: f.result() for n, f in futs.items()}

    def eine(n):
        g = res(R[n], "MedicationAdministration")
        return g[0] if len(g) == 1 else None

    print("== Dosis und Infusionsmenge: lesbare Angaben")
    lesbar = [("inf-ml", 500, "mL", "ml"), ("inf-ml-kompakt", 500, "mL", "ml"), ("inf-ml-gross", 500, "mL", "ml"), ("inf-ml-versal", 500, "mL", "ml"),
              ("inf-dezimal-komma", 0.5, "mL", "ml"), ("med-mg-komma", 0.1, "mg", "mg"), ("med-mg-punkt", 0.1, "mg", "mg"), ("med-g", 2, "g", "g"),
              ("med-mikro", 100, "ug", "µg"), ("med-ug", 100, "ug", "µg"), ("med-mcg", 100, "ug", "µg")]
    for n, w, c, u in lesbar:
        g, r = eine(n), R[n]
        check(f"M-01 {n}: dosage.dose {w} {c} (unit {u}), Text unveraendert, keine Meldung, Exit 0",
              r["rc"] == 0 and g is not None and dose_ok(g, w, c, u) and g["dosage"]["text"] == Q[n]["item"][-1]["item"][0]["item"][1]["answer"][0]["valueString"] and not r["issues"],
              str(dose(g) if g else None) + str(r["issues"]))

    print("\n== Dosis und Infusionsmenge: nicht lesbar oder fehlend")
    for n in ("med-text", "med-ohne-zahl", "med-ohne-einheit", "med-andere-einheit", "med-negativ"):
        g, r = eine(n), R[n]
        check(f"M-02 {n}: Text bleibt, dosage.dose mit data-absent-reason unknown, genau eine Meldung SCRIPT_LOG (information)",
              r["rc"] == 0 and g is not None and dose_unbekannt(g) and g["dosage"].get("text") and r["issues"] == [("SCRIPT_LOG", "information")], str(dose(g) if g else None) + str(r["issues"]))
    for n in ("med-ohne-angabe", "inf-ohne-angabe"):
        g, r = eine(n), R[n]
        check(f"M-03 {n}: Gabe bleibt, dosage.dose mit data-absent-reason unknown, Applikationsweg steht", r["rc"] == 0 and g is not None and dose_unbekannt(g) and g["dosage"].get("route"), str(g.get("dosage") if g else None))
        check(f"M-03 {n}: fehlende Angabe wird im Bericht gemeldet (genau eine Meldung, nennt 'fehlt')", len(r["issues"]) == 1 and r["issues"][0][0] == "SCRIPT_LOG" and "fehlt" in r["texte"][0], str(r["texte"]))
    for n in AMB:
        g, r = eine(n), R[n]
        check(f"M-04 {n} ({Q[n]['item'][-1]['item'][0]['item'][1]['answer'][0]['valueString']}): data-absent-reason, genau eine Meldung, die 'mehrdeutig' nennt",
              r["rc"] == 0 and g is not None and dose_unbekannt(g) and r["issues"] == [("SCRIPT_LOG", "information")] and "mehrdeutig" in r["texte"][0], str(dose(g) if g else None) + str(r["texte"]))
    for n, (art, code, t, w, c, u) in EIND.items():
        g, r = eine(n), R[n]
        check(f"M-04b {n} ({t}): dosage.dose {w} {c}, keine Meldung", r["rc"] == 0 and g is not None and dose_ok(g, w, c, u) and not r["issues"], str(dose(g) if g else None) + str(r["texte"]))
    g, r = eine("ueber-zwei-stellen"), R["ueber-zwei-stellen"]
    bekannt("M-04c mehr als zwei Nachkommastellen ('1,5000 ml') werden nicht gelesen", g is not None and dose(g).get("value") == 1.5,
            g is not None and dose_unbekannt(g) and len(r["issues"]) == 1, f"dosage.dose = {dose(g) if g else None}, Meldungen: {r['texte']}")
    g = eine("med-tausenderpunkt")
    check("M-04 '1.000 ml' wird nicht als 1 ml gelesen", g is not None and dose(g).get("value") != 1, f"dosage.dose = {dose(g) if g else None}")

    print("\n== Zuordnung zur Untergruppe")
    r = R["zwei-gaben"]; gs = {x["medicationCodeableConcept"]["coding"][0]["code"]: x for x in res(r, "MedicationAdministration")}
    check("M-05 zwei Gaben: jede Gabe traegt die Menge ihrer Untergruppe (0,1 mg und 250 ml)", r["rc"] == 0 and set(gs) == {"1001iv", "3002iv"} and dose_ok(gs["1001iv"], 0.1, "mg", "mg") and dose_ok(gs["3002iv"], 250, "mL", "ml"), str({k: dose(v) for k, v in gs.items()}))
    r = R["zwei-gleiche-codes"]; gs = res(r, "MedicationAdministration")
    check("M-05 zwei Gaben mit gleichem Code: zwei Ressourcen, die Mengen 0,1 mg und 0,2 mg gehoeren je zu einer Gabe", len(gs) == 2 and sorted(dose(x).get("value") for x in gs) == [0.1, 0.2], str([dose(x) for x in gs]))

    print("\n== Zeitbezug")
    g = eine("zeit-beide")
    check("M-06 beide Zeiten: effectivePeriod von Alarmierung bis Patientenuebergabe", g is not None and g.get("effectivePeriod") == {"start": beginn, "end": ende} and "effectiveDateTime" not in g, str(g and {k: v for k, v in g.items() if k.startswith("effective")}))
    for n in ("zeit-ohne-uebergabe", "zeit-ohne-alarm", "zeit-ohne-beide"):
        g = eine(n)
        check(f"M-07 {n}: effectiveDateTime = authored, kein effectivePeriod", g is not None and g.get("effectiveDateTime") == authored and "effectivePeriod" not in g, str(g and {k: v for k, v in g.items() if k.startswith("effective")}))
    bekannt("M-07 fehlende Einsatzzeit wird im Bericht gemeldet", not R["zeit-ohne-alarm"]["issues"], any(i[0] == "SCRIPT_LOG" for i in R["zeit-ohne-alarm"]["issues"]), str(R["zeit-ohne-alarm"]["issues"]))

    print("\n== Profil, Verweise, Abschnitt")
    g = eine("med-mg-komma"); pat = [x for x in res(R["med-mg-komma"], "Patient")]; enc = res(R["med-mg-komma"], "Encounter")
    check("M-08 Profil aktin-pr-prae-medikationsgabe, status completed, subject und context gesetzt, route mit Code",
          g is not None and g["meta"]["profile"] == ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-medikationsgabe"] and g["status"] == "completed" and g.get("subject", {}).get("reference", "").startswith("urn:uuid:")
          and g.get("context", {}).get("reference", "").startswith("urn:uuid:") and g["dosage"]["route"]["coding"], str(g))
    check("M-08 subject und context zeigen auf die Ressourcen im Bundle", g is not None and len(pat) == 1 and len(enc) == 1, str(len(pat)) + str(len(enc)))

    print("\n== Vorbehandlung und Negativaussage")
    r = R["vorbehandlung"]
    check("M-09 Code 1097xx: eine MedicationStatement, keine MedicationAdministration, Abschnitt Medikation mit 1 Eintrag",
          r["rc"] == 0 and len(res(r, "MedicationStatement")) == 1 and not res(r, "MedicationAdministration") and sections(r).get("Medikation") == 1, str(sections(r)))
    r = R["vorbehandlung-und-gabe"]
    check("M-09 Vorbehandlung und Gabe: je eine Ressource, Abschnitt Medikation mit 2 Eintraegen", r["rc"] == 0 and len(res(r, "MedicationStatement")) == 1 and len(res(r, "MedicationAdministration")) == 1 and sections(r).get("Medikation") == 2, str(sections(r)))
    for n in ("negativ-med", "negativ-inf"):
        r = R[n]
        check(f"M-10 {n} (999999) allein: keine Medikationsressource, kein Abschnitt Medikation, Exit 0, keine Meldung",
              r["rc"] == 0 and not res(r, "MedicationAdministration") and not res(r, "MedicationStatement") and "Medikation" not in sections(r) and not r["issues"], str(sections(r)) + str(r["issues"]))
    r = R["negativ-und-gabe"]
    check("M-10 999999 neben einer echten Gabe: nur die echte Gabe, Abschnitt mit 1 Eintrag", r["rc"] == 0 and len(res(r, "MedicationAdministration")) == 1 and sections(r).get("Medikation") == 1, str(sections(r)))

    check("M-90 kein Lauf mit Exit 2 oder 3", all(r["rc"] in (0, 1) for r in R.values()), str({n: r["rc"] for n, r in R.items() if r["rc"] not in (0, 1)}))
    print(f"\nPASS {len(passed)}, FAIL {len(failed)}, ABW {len(abw)}")
    for n in abw: print("  ABW", n)
    sys.exit(1 if failed else 0)


main()
