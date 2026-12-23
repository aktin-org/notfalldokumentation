#!/usr/bin/env python3
"""Testpaar zum Beispiel Trauma (VI-45): QuestionnaireResponse aktin-beispiel-prae-trauma-qr -> Dokument-Bundle.

Aufruf:
  python3 trauma_tests.py --base <.../translationstests> --maps <input/maps> --conceptmaps <Ordner mit ConceptMap-*.json> \\
         --package <output/package.tgz> --jar <fml-runtime-0.1.0.jar> [--extra-cp <Ordner>] [--work <Ordner>]

Die QuestionnaireResponse wird aus dem Paket gelesen (examples/), der Vergleichswert liegt unter
<base>/trauma/expected/Bundle-trauma-runtime.json. Das ist ein Ergebnis der Runtime, kein unabhaengig erstelltes Bundle:
Die Pruefung F-01 zeigt Aenderungen an, sie belegt nicht, dass das Ergebnis fachlich richtig ist. Das belegen F-02 bis F-10
mit Werten, die aus der QuestionnaireResponse folgen. Mit CodeSystems im Paket ist die Pruefung der Anzeigenamen aktiv."""
import argparse, glob, json, os, shutil, subprocess, sys, tarfile
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import docnorm

MAIN = "http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung"
QR = "package/examples/QuestionnaireResponse-aktin-beispiel-prae-trauma-qr.json"
P = F = 0
def check(name, ok, detail=""):
    global P, F
    if ok: P += 1; print("PASS ", name)
    else: F += 1; print("FAIL ", name, "|", detail)

def main():
    global P, F
    ap = argparse.ArgumentParser()
    ap.add_argument("--base", required=True); ap.add_argument("--maps", required=True); ap.add_argument("--conceptmaps", required=True)
    ap.add_argument("--package", required=True); ap.add_argument("--jar", required=True); ap.add_argument("--extra-cp", default="")
    ap.add_argument("--work", default="trauma-work"); ap.add_argument("--update", action="store_true", help="Vergleichswert neu schreiben")
    a = ap.parse_args()
    work = os.path.abspath(a.work); shutil.rmtree(work, ignore_errors=True); os.makedirs(work + "/css")
    with tarfile.open(a.package) as t:
        for m in t.getmembers():
            if m.name == QR: open(f"{work}/qr.json", "wb").write(t.extractfile(m).read())
            elif m.isfile() and os.path.basename(m.name).startswith("CodeSystem-") and m.name.count("/") == 1:
                open(f"{work}/css/{os.path.basename(m.name)}", "wb").write(t.extractfile(m).read())
    check("F-00 QuestionnaireResponse im Paket (examples/)", os.path.exists(f"{work}/qr.json"))
    if not os.path.exists(f"{work}/qr.json"): sys.exit(1)
    cp = (a.extra_cp + os.pathsep if a.extra_cp else "") + a.jar
    cmd = ["java", "-Xmx2g", "-cp", cp, "org.example.fmlrt.Main", "transform", "--map", MAIN, "--source", f"{work}/qr.json",
           "--resources", a.maps, "--resources", a.conceptmaps, "--resources", f"{work}/css", "--out", f"{work}/bundle.json", "--report", f"{work}/report.json"]
    rc = subprocess.run(cmd, capture_output=True, text=True, timeout=600).returncode
    check("T-01 Transformation: Exit 0", rc == 0, f"rc={rc}")
    if rc != 0: print(f"\nPASS {P}, FAIL {F}"); sys.exit(1)
    b = json.load(open(f"{work}/bundle.json", encoding="utf-8")); rep = json.load(open(f"{work}/report.json", encoding="utf-8"))
    iss = [i for i in rep.get("issue", []) if i.get("diagnostics") != "No issues."]
    check("T-02 keine Meldung im Bericht (auch kein DISPLAY_MISMATCH, UNMAPPED, SOURCE_NOT_IN_MODEL)", not iss, str([(i["severity"], i["diagnostics"][:80]) for i in iss]))
    R = [e["resource"] for e in b["entry"]]
    types = [r["resourceType"] for r in R]
    check("F-02 30 Ressourcen: Composition, Patient, Encounter, Organization, EpisodeOfCare, 22 Observation, Condition, 2 MedicationAdministration",
          len(R) == 30 and types.count("Observation") == 22 and types.count("MedicationAdministration") == 2 and types.count("Condition") == 1 and types[:5] == ["Composition", "Patient", "Encounter", "Organization", "EpisodeOfCare"], str({t: types.count(t) for t in set(types)}))
    sec = {s["title"]: len(s.get("entry", [])) for s in R[0]["section"]}
    check("F-03 vier Abschnitte mit 16, 6, 1 und 2 Eintraegen, kein Abschnitt Hinweise", sec == {"Vitalparameter und Scores": 16, "Befunde": 6, "Verdachtsdiagnosen": 1, "Medikation": 2}, str(sec))
    ob = [r for r in R if r["resourceType"] == "Observation"]
    def codes(r): return {c.get("code") for c in r.get("code", {}).get("coding", [])}
    n = lambda c: sum(1 for r in ob if c in codes(r))
    check("F-04 Erst- und Abschlussbefund: je Herzfrequenz, Atemfrequenz, Sauerstoffsaettigung, GCS, Blutdruck (8867-4, 9279-1, 2708-6, 9269-2, 85354-9 je zweimal)",
          all(n(c) == 2 for c in ("8867-4", "9279-1", "2708-6", "9269-2", "85354-9")), str({c: n(c) for c in ("8867-4", "9279-1", "2708-6", "9269-2", "85354-9")}))
    check("F-05 Schmerzerleben tolerabel (5085 = 01) als Beobachtung mit Code schmerz-tolerabel", n("schmerz-tolerabel") == 1)
    check("F-06 Bewusstseinslage zweimal (5206 und 5207, SNOMED 6942003)", n("6942003") == 2, str(n("6942003")))
    check("F-07 Atmung, Hautbefund, psychischer Zustand und Herzaktion rhythmisch je einmal (106048009, 106076001, 363870007, 364074009)",
          all(n(c) == 1 for c in ("106048009", "106076001", "363870007", "364074009")), str({c: n(c) for c in ("106048009", "106076001", "363870007", "364074009")}))
    ma = [r for r in R if r["resourceType"] == "MedicationAdministration"]
    d = [r.get("dosage", {}).get("dose") for r in ma]
    check("F-08 Piritramid 7,5 mg (aus \"7,5 mg\") und Vollelektrolytloesung 500 ml, beide intravenoes",
          d == [{"value": 7.5, "unit": "mg", "system": "http://unitsofmeasure.org", "code": "mg"}, {"value": 500, "unit": "ml", "system": "http://unitsofmeasure.org", "code": "mL"}]
          and all(r["dosage"]["route"]["coding"][0]["code"] == "47625008" for r in ma), str(d))
    cond = [r for r in R if r["resourceType"] == "Condition"][0]
    check("F-09 Verdachtsdiagnose 2702 als Condition", any(c.get("code") == "2702" for c in cond["code"]["coding"]), str(cond["code"]))
    sev = [c_ for c_ in cond.get("severity", {}).get("coding", [])]
    check("F-10 Schweregrad zu 2702 (mittel): severity.coding = SNOMED CT 6736007 (ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad)",
          len(sev) == 1 and sev[0].get("system") == "http://snomed.info/sct" and sev[0].get("code") == "6736007", str(cond.get("severity")))
    exp_p = f"{a.base}/trauma/expected/Bundle-trauma-runtime.json"
    if a.update:
        os.makedirs(os.path.dirname(exp_p), exist_ok=True); json.dump(b, open(exp_p, "w", encoding="utf-8"), ensure_ascii=False, indent=1); print("geschrieben:", exp_p)
    else:
        exp = json.load(open(exp_p, encoding="utf-8")); dd = docnorm.diff(exp, b)
        check("F-01 Ergebnis gleich dem gespeicherten Ergebnis der Runtime (ohne Kennungen)", not dd, f"{len(dd)} Abweichungen, zum Beispiel {dd[:3]}")
    print(f"\nPASS {P}, FAIL {F}"); sys.exit(1 if F else 0)
main()
