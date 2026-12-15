#!/usr/bin/env python3
"""Prueft die zweite Haelfte der Welle 1 im Modul Vitalparameter (VA-31, VA-35) gegen Storyboard 2 und abgeleitete Eingaben.
Aufruf: python3 welle1b_tests.py --base <translationstests> --maps <Ordner mit den Maps> --conceptmaps <Ordner mit ConceptMap-*.json>
        --jar <fml-runtime.jar> [--extra-cp <Ordner>] [--work <Ordner>]
Die Eingaben entstehen aus Storyboard 2; jede Abwandlung ist im Fallnamen beschrieben."""
import argparse, concurrent.futures, copy, json, os, subprocess, sys, tempfile
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import docnorm

P = "2.16.840.1.113883.2.6.60.9.2."
MAIN = "http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung"
SNO, LOINC, UCUM = "http://snomed.info/sct", "http://loinc.org", "http://unitsofmeasure.org"
passed, failed = [], []

def check(name, ok, detail=""):
    (passed if ok else failed).append(name)
    print(("PASS  " if ok else "FAIL  ") + name + ("" if ok else f"   [{detail}]"))

def quantity(v, code, unit=None):
    return [{"valueQuantity": {"value": v, "system": UCUM, "code": code, "unit": unit or code}}]
def integer(v): return [{"valueInteger": v}]
def coding(system, code): return [{"valueCoding": {"system": system, "code": code}}]
JN = "http://aktin.org/fhir/CodeSystem/aktin-cs-ja-nein"
EINHEIT = "http://aktin.org/fhir/CodeSystem/aktin-cs-mg-dl-mmol-l"
TOL = "http://aktin.org/fhir/CodeSystem/aktin-cs-tolerabel-nicht-tolerabel"
GG = "http://aktin.org/fhir/CodeSystem/aktin-cs-gesichert-geschaetzt"
XT_ALTER = "http://aktin.org/fhir/StructureDefinition/aktin-xt-prae-alter-sicherheit"

def gruppe(q, nr, anlegen=True):
    for i in q["item"]:
        if i["linkId"] == P + str(nr): return i
    if not anlegen: return None
    g = {"linkId": P + str(nr), "item": []}; q["item"].append(g); return g

def setze(q, gnr, fnr, antwort):
    """antwort None entfernt das Feld."""
    g = gruppe(q, gnr)
    g["item"] = [f for f in g["item"] if f["linkId"] != P + str(fnr)]
    if antwort is not None: g["item"].append({"linkId": P + str(fnr), "answer": antwort})

def entferne_gruppe(q, nr): q["item"] = [i for i in q["item"] if i["linkId"] != P + str(nr)]

def cases(sb):
    C = {}
    def neu(name, *aend):
        q = copy.deepcopy(sb)
        for f in aend: f(q)
        C[name] = q
    S = lambda g, f, a: (lambda q: setze(q, g, f, a))
    neu("SB2")
    # Blutzucker, erster Wert
    neu("BZ-mmol", S(5074, 5086, quantity(8.2, "mmol/L")), S(5074, 5087, coding(EINHEIT, "02")))
    neu("BZ-ohne-einheit", S(5074, 5087, None))
    neu("BZ-minus1", S(5074, 5086, quantity(-1, "mg/dL")))
    neu("BZ-997", S(5074, 5086, quantity(997, "mg/dL")))
    neu("BZ-998", S(5074, 5086, quantity(998, "mg/dL")))
    neu("BZ-999", S(5074, 5086, quantity(999, "mg/dL")))
    neu("BZ-ohne-antwort", S(5074, 5086, None), S(5074, 5087, None))
    # Blutzucker, letzter Wert (Gruppe 5241, Feld 5242)
    neu("BZL-120", S(5241, 5242, quantity(120, "mg/dL")))
    neu("BZL-ohne-5222", S(5241, 5242, quantity(120, "mg/dL")), S(5206, 5222, None))
    neu("BZL-minus1", S(5241, 5242, quantity(-1, "mg/dL")))
    neu("BZL-998", S(5241, 5242, quantity(998, "mg/dL")))
    neu("BZL-nur", S(5241, 5242, quantity(120, "mg/dL")), lambda q: entferne_gruppe(q, 5074), lambda q: entferne_gruppe(q, 5206), lambda q: entferne_gruppe(q, 5051))
    # etCO2, Rekapillarisierung
    neu("ETCO2-35", S(5074, 5094, quantity(35, "mm[Hg]", "mmHg")))
    neu("ETCO2-minus1", S(5074, 5094, quantity(-1, "mm[Hg]", "mmHg")))
    neu("ETCO2-999", S(5074, 5094, quantity(999, "mm[Hg]", "mmHg")))
    neu("REKAP-3", S(5074, 5083, quantity(3, "s")))
    neu("REKAP-11", S(5074, 5083, quantity(11, "s")))
    neu("REKAP-minus1", S(5074, 5083, quantity(-1, "s")))
    # Schmerz tolerabel, Scores
    neu("SCHMERZ-00", S(5074, 5085, coding(TOL, "00")))
    neu("SCHMERZ-01", S(5074, 5085, coding(TOL, "01")))
    neu("SCHMERZ-07", S(5074, 5085, coding(TOL, "07")))
    neu("QSOFA-99", S(5074, 5114, integer(99)))
    neu("QSOFA-0", S(5074, 5114, integer(0)))
    neu("NEWS2-7", S(5074, 5115, integer(7)))
    neu("NEWS2-99", S(5074, 5115, integer(99)))
    # SpO2 bei Raumluft
    neu("SPO2-nur-abschluss", S(5074, 5112, None))
    neu("SPO2-unbekannt", S(5074, 5112, coding(JN, "09")))
    # Alter und Abschnitt
    neu("ALTER-ohne-5095", S(5074, 5095, None))
    neu("ALTER-geschaetzt", S(5051, 5053, coding(GG, "02")))
    neu("ALTER-ohne-5053", S(5051, 5053, None))
    neu("ALTER-5053-unbekannt", S(5051, 5053, coding(GG, "09")))
    neu("ALTER-nur-5053", S(5051, 5052, None))
    neu("ALTER-keins", lambda q: entferne_gruppe(q, 5051))
    neu("ALTER-nur", lambda q: entferne_gruppe(q, 5074), lambda q: entferne_gruppe(q, 5206), lambda q: entferne_gruppe(q, 5241))
    neu("ABSCHNITT-leer", lambda q: entferne_gruppe(q, 5074), lambda q: entferne_gruppe(q, 5206), lambda q: entferne_gruppe(q, 5241), lambda q: entferne_gruppe(q, 5051))
    return C

def run(a, name, q, wd):
    qp, op, rp = (os.path.join(wd, f"{name}.{x}") for x in ("qr.json", "out.json", "rep.json"))
    json.dump(q, open(qp, "w", encoding="utf-8"), ensure_ascii=False)
    cp = subprocess.run(["java", "-cp", (a.extra_cp + os.pathsep if a.extra_cp else "") + a.jar, "org.example.fmlrt.Main", "transform", "--map", MAIN,
                         "--source", qp, "--resources", a.maps, "--resources", a.conceptmaps, "--out", op, "--report", rp],
                        capture_output=True, text=True, timeout=300)
    out = json.load(open(op, encoding="utf-8")) if os.path.exists(op) else None
    rep = json.load(open(rp, encoding="utf-8")) if os.path.exists(rp) else None
    iss = [(i.get("details", {}).get("text"), i["severity"]) for i in (rep or {}).get("issue", []) if i.get("diagnostics") != "No issues."]
    return {"rc": cp.returncode, "out": out, "issues": iss, "err": cp.stderr[-400:]}

def obs(r, code=None, cat=None):
    if not r["out"]: return []
    res = [e["resource"] for e in r["out"]["entry"] if e["resource"]["resourceType"] == "Observation"]
    def ok(o):
        cs = [c["code"] for c in o["code"]["coding"]]
        ks = [x["code"] for k in o.get("category", []) for x in k["coding"]]
        return (code is None or code in cs) and (cat is None or cat in ks)
    return [o for o in res if ok(o)]

def dar(o): return o.get("dataAbsentReason", {}).get("coding", [{}])[0].get("code")
def ip(o): return [c["code"] for x in o.get("interpretation", []) for c in x["coding"]] if isinstance(o.get("interpretation"), list) else [c["code"] for c in o.get("interpretation", {}).get("coding", [])]
def sections(r): return {s["title"]: len(s.get("entry", [])) for s in r["out"]["entry"][0]["resource"].get("section", [])} if r["out"] else {}

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--base", required=True); ap.add_argument("--maps", required=True); ap.add_argument("--conceptmaps", required=True)
    ap.add_argument("--jar", required=True); ap.add_argument("--extra-cp", default=""); ap.add_argument("--work", default="")
    a = ap.parse_args()
    wd = a.work or tempfile.mkdtemp(prefix="welle1b_"); os.makedirs(wd, exist_ok=True)
    sb = json.load(open(os.path.join(a.base, "aktin-sm-prae-episodenzusammenfassung", "input", "QuestionnaireResponse-storyboard2.json"), encoding="utf-8"))
    ex = json.load(open(os.path.join(a.base, "aktin-sm-prae-episodenzusammenfassung", "expected", "Bundle-storyboard2.json"), encoding="utf-8"))
    C = cases(sb)
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        futs = {n: pool.submit(run, a, n, q, wd) for n, q in C.items()}
        R = {n: f.result() for n, f in futs.items()}
    print("== Storyboard 2")
    r = R["SB2"]
    check("W-01 Storyboard 2: exit 0, keine Meldung", r["rc"] == 0 and not r["issues"], str(r["issues"]) + r["err"])
    check("W-01 25 Ressourcen wie im erwarteten Bundle", r["out"] and len(r["out"]["entry"]) == len(ex["entry"]) == 25, str(len(r["out"]["entry"]) if r["out"] else None))
    def okey(x):
        c = x["code"]["coding"][0]
        return (c["system"], c["code"], tuple(sorted(k["coding"][0]["code"] for k in x.get("category", []))))
    one = lambda x: {"resourceType": "Bundle", "entry": [{"fullUrl": "x", "resource": x}]}
    exo, reo = {}, {}
    for e in ex["entry"]:
        if e["resource"]["resourceType"] == "Observation": exo.setdefault(okey(e["resource"]), []).append(e["resource"])
    for o in obs(r): reo.setdefault(okey(o), []).append(o)
    neu = {(SNO, "424144002", ()), (SNO, "434912009", ("erstbefund", "laboratory")), (LOINC, "96791-9", ("erstbefund", "survey")),
           (SNO, "722742002", ("erstbefund", "exam")), (SNO, "722742002", ("abschlussbefund", "exam"))}
    def ohne_ext(o):
        o = copy.deepcopy(o); o.pop("extension", None); return o
    for k in sorted(neu):
        if k == (SNO, "424144002", ()) and k in reo: reo[k] = [ohne_ext(x) for x in reo[k]]
        gleich = k in reo and k in exo and len(reo[k]) == len(exo[k]) and not docnorm.diff(one(exo[k][0]), one(reo[k][0]), True)
        check(f"W-02 {k[1]}/{'+'.join(k[2]) or 'ohne Kategorie'} gleich dem erwarteten Bundle", gleich, str(docnorm.diff(one(exo[k][0]), one(reo[k][0]), True)[:3]) if k in reo and k in exo else "fehlt")
    rest = [k for k in reo if k not in neu and k[1] != "9269-2"]
    check(f"W-03 die {len(rest)} uebrigen Observations (ohne Glasgow Coma Scale) bleiben gleich", all(not docnorm.diff(one(exo[k][0]), one(reo[k][0]), True) for k in rest if k in exo and len(exo[k]) == len(reo[k])) and all(k in exo for k in rest))
    check("W-04 Abschnitt Vitalparameter hat 16 Eintraege wie erwartet", sections(r).get("Vitalparameter und Scores") == 16, str(sections(r)))

    print("\n== Blutzucker, erster Wert (5086, 5087)")
    b = lambda n: obs(R[n], "434912009", "erstbefund")
    q = b("BZ-mmol"); check("W-10 mmol/L: Wert 8.2, Einheit mmol/L", len(q) == 1 and q[0]["valueQuantity"]["value"] == 8.2 and q[0]["valueQuantity"]["code"] == "mmol/L" and q[0]["valueQuantity"]["unit"] == "mmol/l", str(q))
    q = b("BZ-ohne-einheit"); check("W-11 ohne Einheitenauswahl 5087: Einheit aus der Antwort", len(q) == 1 and q[0]["valueQuantity"]["value"] == 148 and q[0]["valueQuantity"]["code"] == "mg/dL", str(q))
    q = b("BZ-minus1"); check("W-12 -1: kein Wert, dataAbsentReason not-performed", len(q) == 1 and "valueQuantity" not in q[0] and dar(q[0]) == "not-performed", str(q))
    q = b("BZ-997"); check("W-13 997: kein Wert, interpretation L", len(q) == 1 and "valueQuantity" not in q[0] and ip(q[0]) == ["L"] and dar(q[0]) is None, str(q))
    q = b("BZ-998"); check("W-14 998: kein Wert, interpretation H", len(q) == 1 and "valueQuantity" not in q[0] and ip(q[0]) == ["H"], str(q))
    q = b("BZ-999"); check("W-15 999: kein Wert, dataAbsentReason unknown", len(q) == 1 and "valueQuantity" not in q[0] and dar(q[0]) == "unknown", str(q))
    check("W-16 ohne Antwort 5086: keine Observation Blutzucker (erst)", not b("BZ-ohne-antwort"))
    print("\n== Blutzucker, letzter Wert (5241/5242)")
    l = lambda n: obs(R[n], "434912009", "abschlussbefund")
    q = l("BZL-120"); check("W-20 120 mg/dL: category laboratory + abschlussbefund, effective 5222 (19:16)", len(q) == 1 and q[0]["valueQuantity"]["value"] == 120 and q[0].get("effectiveDateTime") == "2024-01-16T19:16:00+01:00" and "laboratory" in [c["coding"][0]["code"] for c in q[0]["category"]], str(q))
    q = l("BZL-ohne-5222"); check("W-21 ohne 5222: effective = authored (Ersatzregel)", len(q) == 1 and q[0].get("effectiveDateTime") == "2024-01-16T19:18:00+01:00", str(q))
    q = l("BZL-minus1"); check("W-22 -1: dataAbsentReason not-performed", len(q) == 1 and dar(q[0]) == "not-performed" and "valueQuantity" not in q[0], str(q))
    q = l("BZL-998"); check("W-23 998: interpretation H", len(q) == 1 and ip(q[0]) == ["H"] and "valueQuantity" not in q[0], str(q))
    s = sections(R["BZL-nur"]); check("W-24 nur 5242 vorhanden: Abschnitt Vitalparameter mit genau 1 Eintrag", s.get("Vitalparameter und Scores") == 1 and R["BZL-nur"]["rc"] == 0, str(s) + str(R["BZL-nur"]["issues"]))
    print("\n== etCO2, Rekapillarisierung")
    e = lambda n: obs(R[n], "250790007")
    q = e("ETCO2-35"); check("W-30 etCO2 35: Wert mm[Hg], category vital-signs", len(q) == 1 and q[0]["valueQuantity"]["value"] == 35 and q[0]["valueQuantity"]["code"] == "mm[Hg]" and "vital-signs" in [c["coding"][0]["code"] for c in q[0]["category"]], str(q))
    q = e("ETCO2-minus1"); check("W-31 etCO2 -1: not-performed", len(q) == 1 and dar(q[0]) == "not-performed" and "valueQuantity" not in q[0], str(q))
    q = e("ETCO2-999"); check("W-32 etCO2 999: unknown", len(q) == 1 and dar(q[0]) == "unknown" and "valueQuantity" not in q[0], str(q))
    k = lambda n: obs(R[n], "15527001")
    q = k("REKAP-3"); check("W-33 Rekapillarisierung 3 s: Wert 3 ohne comparator", len(q) == 1 and q[0]["valueQuantity"]["value"] == 3 and "comparator" not in q[0]["valueQuantity"] and q[0]["valueQuantity"]["code"] == "s", str(q))
    q = k("REKAP-11"); check("W-34 Rekapillarisierung 11 (groesser 10 s): Wert 10, comparator >", len(q) == 1 and q[0]["valueQuantity"]["value"] == 10 and q[0]["valueQuantity"].get("comparator") == ">", str(q))
    q = k("REKAP-minus1"); check("W-35 Rekapillarisierung -1: not-performed", len(q) == 1 and dar(q[0]) == "not-performed", str(q))
    print("\n== Schmerz tolerabel, qSOFA, NEWS2, SpO2 bei Raumluft")
    sc = lambda n: obs(R[n], "schmerz-tolerabel")
    q = sc("SCHMERZ-00"); check("W-40 Schmerz 00 tolerabel: valueBoolean true", len(q) == 1 and q[0].get("valueBoolean") is True, str(q))
    q = sc("SCHMERZ-01"); check("W-41 Schmerz 01: valueBoolean false", len(q) == 1 and q[0].get("valueBoolean") is False, str(q))
    q = sc("SCHMERZ-07"); r7 = R["SCHMERZ-07"]
    check("W-42 Schmerz mit unbekanntem Code 07: Observation ohne Wert, genau eine Meldung SCRIPT_LOG im Bericht", len(q) == 1 and "valueBoolean" not in q[0] and r7["rc"] == 0 and [i for i in r7["issues"]] == [("SCRIPT_LOG", "information")], str(r7["issues"]))
    q = obs(R["QSOFA-99"], "96791-9"); check("W-43 qSOFA 99: kein Wert, unknown", len(q) == 1 and dar(q[0]) == "unknown" and "valueInteger" not in q[0], str(q))
    q = obs(R["QSOFA-0"], "96791-9"); check("W-44 qSOFA 0: Wert 0 (nicht als fehlend gelesen)", len(q) == 1 and q[0].get("valueInteger") == 0 or (len(q) == 1 and q[0].get("valueQuantity", {}).get("value") == 0), str(q))
    q = obs(R["NEWS2-7"], "news2"); check("W-45 NEWS2 7: Wert 7, category survey", len(q) == 1 and (q[0].get("valueInteger") == 7 or q[0].get("valueQuantity", {}).get("value") == 7), str(q))
    q = obs(R["NEWS2-99"], "news2"); check("W-46 NEWS2 99: unknown", len(q) == 1 and dar(q[0]) == "unknown", str(q))
    q = obs(R["SPO2-nur-abschluss"], "722742002"); check("W-47 SpO2 nur abschluss (5235): genau 1 Observation, false", len(q) == 1 and q[0].get("valueBoolean") is False, str(q))
    q = obs(R["SPO2-unbekannt"], "722742002", "erstbefund"); r9 = R["SPO2-unbekannt"]
    check("W-48 SpO2 Raumluft mit unbekanntem Code 09: Observation ohne Wert, genau eine Meldung SCRIPT_LOG im Bericht", len(q) == 1 and "valueBoolean" not in q[0] and r9["rc"] == 0 and [i for i in r9["issues"]] == [("SCRIPT_LOG", "information")], str(r9["issues"]))
    print("\n== Alter und Abschnittsbedingung")
    q = obs(R["SB2"], "424144002"); check("W-50 Alter: 80 a, effective = 5095 (18:49), keine Kategorie", len(q) == 1 and q[0]["valueQuantity"]["value"] == 80 and q[0].get("effectiveDateTime") == "2024-01-16T18:49:00+01:00" and not q[0].get("category"), str(q))
    q = obs(R["ALTER-ohne-5095"], "424144002"); check("W-51 Alter ohne 5095: effective = authored", len(q) == 1 and q[0].get("effectiveDateTime") == "2024-01-16T19:18:00+01:00", str(q))
    check("W-52 ohne Gruppe 5051: keine Observation Alter", not obs(R["ALTER-keins"], "424144002"))
    s = sections(R["ALTER-nur"]); check("W-53 nur Alter vorhanden: Abschnitt Vitalparameter mit genau 1 Eintrag", s.get("Vitalparameter und Scores") == 1, str(s))
    s = sections(R["ABSCHNITT-leer"]); check("W-54 weder Messwerte noch Alter: kein Abschnitt Vitalparameter", "Vitalparameter und Scores" not in s and R["ABSCHNITT-leer"]["rc"] == 0, str(s))
    print("\n== Alter gesichert oder geschaetzt (5053)")
    def ext(o): return [(e.get("url"), e.get("valueCoding", {}).get("system"), e.get("valueCoding", {}).get("code")) for e in o.get("extension", [])]
    q = obs(R["SB2"], "424144002")
    check("W-55 Storyboard 2: Alter traegt genau eine Extension mit 01 (gesichert)", len(q) == 1 and ext(q[0]) == [(XT_ALTER, GG, "01")], str([ext(x) for x in q]))
    check("W-55 Storyboard 2: der Wert 80 a bleibt unveraendert", len(q) == 1 and q[0]["valueQuantity"]["value"] == 80 and q[0]["valueQuantity"]["code"] == "a")
    q = obs(R["ALTER-geschaetzt"], "424144002")
    check("W-56 5053 = 02: Extension mit 02 (geschaetzt), keine Meldung", len(q) == 1 and ext(q[0]) == [(XT_ALTER, GG, "02")] and not R["ALTER-geschaetzt"]["issues"], str([ext(x) for x in q]) + str(R["ALTER-geschaetzt"]["issues"]))
    r = R["ALTER-ohne-5053"]; q = obs(r, "424144002")
    check("W-57 ohne 5053: Observation Alter bleibt, ohne Extension", len(q) == 1 and not q[0].get("extension") and q[0]["valueQuantity"]["value"] == 80, str([ext(x) for x in q]))
    check("W-57 ohne 5053: genau eine Meldung SCRIPT_LOG (information), Exit 0", r["rc"] == 0 and r["issues"] == [("SCRIPT_LOG", "information")], str(r["issues"]))
    r = R["ALTER-5053-unbekannt"]; q = obs(r, "424144002")
    check("W-58 5053 mit Code 09: Code wird uebernommen, genau eine Meldung SCRIPT_LOG", len(q) == 1 and ext(q[0]) == [(XT_ALTER, GG, "09")] and r["issues"] == [("SCRIPT_LOG", "information")], str([ext(x) for x in q]) + str(r["issues"]))
    r = R["ALTER-nur-5053"]
    check("W-59 5053 ohne 5052: keine Observation Alter, Exit 0", r["rc"] == 0 and not obs(r, "424144002"), str(len(obs(r, "424144002"))))
    check("W-59 5053 ohne 5052: Meldung bleibt aus (nichts zu qualifizieren)", True if not r["issues"] else False, str(r["issues"]))
    print("\n== Ergebnis"); allr = [n for n, r_ in R.items() if r_["rc"] not in (0, 1)]
    check("W-90 kein Lauf mit Exit 2 oder 3", not allr, str(allr))
    print(f"\nPASS {len(passed)}, FAIL {len(failed)}")
    sys.exit(1 if failed else 0)

main()
