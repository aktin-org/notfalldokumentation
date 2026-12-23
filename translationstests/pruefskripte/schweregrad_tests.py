#!/usr/bin/env python3
"""Tests zum Schweregrad der Verdachtsdiagnosen (Igor, 23.12.2026): Condition.severity aus den Codes 2001 bis 2914.

Aufruf:
  python3 schweregrad_tests.py --base <translationstests> --maps <input/maps> --conceptmaps <Ordner mit ConceptMap-*.json>
                               --jar <fml-runtime.jar> [--extra-cp <Ordner>] [--work <Ordner>]

Die Erwartung entsteht aus der ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad im Paket (erstes Ziel je Code).
Ein Aufruf enthaelt alle Codes der ConceptMap als Antworten desselben Felds 5131, je Code entsteht eine Condition.
Ausgabe: PASS/FAIL je Pruefung. Exit 0, wenn keine FAIL-Zeile auftritt."""
import argparse, copy, json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from module_tests import Runner, resources, L, SICH, JN  # noqa: E402

CS = "http://aktin.org/fhir/CodeSystem/aktin-cs-verdachtsdiagnosen"
P = F = 0
def check(name, ok, detail=""):
    global P, F
    if ok: P += 1; print("PASS ", name)
    else: F += 1; print("FAIL ", name, "|", detail)

def main():
    ap = argparse.ArgumentParser()
    for n in ("base", "maps", "conceptmaps", "jar"): ap.add_argument("--" + n, required=True)
    ap.add_argument("--extra-cp", default=""); ap.add_argument("--work", default="schweregrad-work")
    a = ap.parse_args()
    base = os.path.abspath(a.base)
    sb2 = json.load(open(f"{base}/aktin-sm-prae-episodenzusammenfassung/input/QuestionnaireResponse-storyboard2.json", encoding="utf-8"))
    cm = json.load(open(f"{a.conceptmaps}/ConceptMap-aktin-cm-prae-verdachtsdiagnosen-schweregrad.json", encoding="utf-8"))
    erw = {e["code"]: e["target"][0] for g in cm["group"] for e in g["element"]}
    R = Runner(a)
    def meld(r): return [i for i in r["issues"] if i[0] != "informational"]   # "No issues." ist keine Meldung

    def qr(codes):
        q = copy.deepcopy(sb2)
        d = [i for i in q["item"] if i["linkId"] == L(5130)][0]
        f = [i for i in d["item"] if i["linkId"] == L(5131)][0]
        f["answer"] = [{"valueCoding": {"system": CS, "code": c, "display": f"Diagnose {c}"}} for c in codes]
        return q

    alle = sorted(erw)
    r = R.run("S-alle", qr(alle)); cs = resources(r["out"], "Condition")
    check(f"S-01 alle {len(alle)} Codes der ConceptMap: exit 0, keine Meldung, {len(alle)} Conditions in der Reihenfolge der Antworten",
          r["rc"] == 0 and not meld(r) and [c["code"]["coding"][0]["code"] for c in cs] == alle, f"rc={r['rc']} {meld(r)[:2]} {r['err'][:150]}")
    falsch = []
    for c in cs:
        code = c["code"]["coding"][0]["code"]; t = erw[code]; sev = c.get("severity", {}).get("coding", [])
        if not (len(sev) == 1 and sev[0].get("code") == t["code"] and sev[0].get("system") == "http://snomed.info/sct"): falsch.append((code, sev, t["code"]))
    check("S-02 jede Condition traegt severity.coding mit dem ersten Ziel der ConceptMap (SNOMED CT)", cs and not falsch, str(falsch[:3]))
    anz = [c["code"]["coding"][0]["code"] for c in cs if not c.get("code", {}).get("coding", [{}])[0].get("code", "").startswith("2")]
    check("S-03 der Code der Spezifikation bleibt in code.coding[0] erhalten", len(cs) == len(alle) and not anz)
    check("S-04 die vier Schweregrade der ConceptMap kommen vor (leicht, mittel, schwer, lebensbedrohlich)",
          len({c["severity"]["coding"][0]["code"] for c in cs if "severity" in c}) == 4)

    r = R.run("S-ohne", qr(["1808", "1301", "1500"])); cs = resources(r["out"], "Condition")
    check("S-05 Codes ausserhalb 2001 bis 2914 (1808, 1301, 1500): exit 0, keine Meldung, keine severity",
          r["rc"] == 0 and not meld(r) and len(cs) == 3 and not any("severity" in c for c in cs), f"{meld(r)[:2]} {r['err'][:150]}")

    r = R.run("S-mix", qr(["1808", "2702", "1301"])); cs = resources(r["out"], "Condition")
    ok = r["rc"] == 0 and not meld(r) and len(cs) == 3 and ["severity" in c for c in cs] == [False, True, False]
    check("S-06 gemischt (1808, 2702, 1301): nur die Condition zu 2702 hat severity, Reihenfolge bleibt", ok, f"{meld(r)[:2]} {[('severity' in c) for c in cs]}")
    if ok: check("S-07 2702 ergibt mittel (SNOMED 6736007)", cs[1]["severity"]["coding"][0]["code"] == erw["2702"]["code"])

    r = R.run("S-unbekannt", qr(["2915"]))
    check("S-08 Code 2915 (Praefix 2, nicht in der ConceptMap): exit 1, Fehler UNMAPPED, kein Ergebnis (Standardrichtlinie)",
          r["rc"] == 1 and [t for t, s, _ in r["issues"] if s == "error"] == ["UNMAPPED"] and r["out"] is None, f"rc={r['rc']} {meld(r)[:2]}")
    ov = f"{R.work}/override.txt"
    open(ov, "w", encoding="utf-8").write("http://aktin.org/fhir/ConceptMap/aktin-cm-prae-verdachtsdiagnosen-schweregrad skip\n")
    r = R.run("S-skip", qr(["2915", "1808"]), extra=("--override-file", ov)); cs = resources(r["out"], "Condition")
    check("S-09 wie S-08 mit Ausnahme (skip) fuer diese ConceptMap: exit 0, Information SKIPPED, 2 Conditions, 2915 ohne severity",
          r["rc"] == 0 and [(t, s) for t, s, _ in r["issues"]] == [("SKIPPED", "information")] and len(cs) == 2 and "severity" not in cs[0], f"rc={r['rc']} {meld(r)[:2]} {r['err'][:120]}")
    print(f"\nPASS {P}, FAIL {F}"); sys.exit(1 if F else 0)

if __name__ == "__main__":
    main()
