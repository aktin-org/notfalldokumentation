#!/usr/bin/env python3
"""Prueft den Namen der Person im Hauptskript (VA-37): Nachname (5055, PatName), Vorname (5057, PatVorname), Pseudonym verwendet (5056, PatPseudonym).
Aufruf: python3 person_tests.py --base <translationstests> --maps <input/maps> --conceptmaps <Ordner mit ConceptMap-*.json> --jar <fml-runtime.jar> [--extra-cp <Ordner>] [--work <Ordner>]
Regel nach I-005a: Mit dem Code 01 bei PatPseudonym ist name.use anonymous, sonst official. Ohne Nachname und Vorname entsteht kein name.
PASS ist bestanden, FAIL ein Fehler, ABW ein bekanntes, nicht gewolltes Verhalten, das ausdruecklich geprueft wird."""
import argparse, concurrent.futures, copy, json, os, subprocess, sys, tempfile
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from linkids import lid

MAIN = "http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung"
passed, failed, abw = [], [], []


def check(name, ok, detail=""):
    (passed if ok else failed).append(name)
    print(("PASS  " if ok else "FAIL  ") + name + ("" if ok else f"   [{detail}]"))


def bekannt(name, ist_bekannt, ok, detail=""):
    if ok: check(name, True)
    elif ist_bekannt: abw.append(name); print(f"ABW   {name}   [{detail}]")
    else: check(name, False, detail)


def patient_q(sb, name=None, vorname=None, pseudonym=None, gruppe=True):
    q = copy.deepcopy(sb)
    for g in q["item"]:
        if g["linkId"] == "Patientendaten":
            g["item"] = [f for f in g["item"] if f["linkId"] not in ("PatName", "PatVorname", "PatPseudonym")]
            if name is not None: g["item"].append({"linkId": "PatName", "answer": [{"valueString": name}]})
            if vorname is not None: g["item"].append({"linkId": "PatVorname", "answer": [{"valueString": vorname}]})
            if pseudonym is not None:
                g["item"].append({"linkId": "PatPseudonym", "answer": [{"valueCoding": {"system": "http://aktin.org/fhir/CodeSystem/aktin-cs-ja-nein", "code": pseudonym}}]})
    if not gruppe: q["item"] = [i for i in q["item"] if i["linkId"] != "Patientendaten"]
    return q


def run(a, name, q, wd):
    qp, op, rp = (os.path.join(wd, f"{name}.{x}") for x in ("qr.json", "out.json", "rep.json"))
    json.dump(q, open(qp, "w", encoding="utf-8"), ensure_ascii=False)
    cp = subprocess.run(["java", "-cp", (a.extra_cp + os.pathsep if a.extra_cp else "") + a.jar, "org.example.fmlrt.Main", "transform", "--map", MAIN,
                         "--source", qp, "--resources", a.maps, "--resources", a.conceptmaps, "--out", op, "--report", rp],
                        capture_output=True, text=True, timeout=300)
    out = json.load(open(op, encoding="utf-8")) if os.path.exists(op) else None
    rep = json.load(open(rp, encoding="utf-8")) if os.path.exists(rp) else None
    iss = [(i.get("details", {}).get("text"), i["severity"], i.get("diagnostics", "")) for i in (rep or {}).get("issue", []) if i.get("diagnostics") != "No issues."]
    return {"rc": cp.returncode, "out": out, "issues": iss, "err": cp.stderr[-400:]}


def patient(r):
    p = [e["resource"] for e in (r["out"] or {}).get("entry", []) if e["resource"]["resourceType"] == "Patient"]
    return p[0] if len(p) == 1 else None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--base", required=True); ap.add_argument("--maps", required=True); ap.add_argument("--conceptmaps", required=True)
    ap.add_argument("--jar", required=True); ap.add_argument("--extra-cp", default=""); ap.add_argument("--work", default="")
    a = ap.parse_args()
    wd = a.work or tempfile.mkdtemp(prefix="person_"); os.makedirs(wd, exist_ok=True)
    sb = json.load(open(os.path.join(a.base, "aktin-sm-prae-episodenzusammenfassung", "input", "QuestionnaireResponse-storyboard2.json"), encoding="utf-8"))
    ex = json.load(open(os.path.join(a.base, "aktin-sm-prae-episodenzusammenfassung", "expected", "Bundle-storyboard2.json"), encoding="utf-8"))
    ex_name = [e["resource"] for e in ex["entry"] if e["resource"]["resourceType"] == "Patient"][0]["name"]
    Q = {"beide": patient_q(sb, "Meier", "Erna"),
         "nur-nachname": patient_q(sb, "Meier", None), "nur-vorname": patient_q(sb, None, "Erna"), "ohne-beide": patient_q(sb, None, None),
         "ohne-gruppe": patient_q(sb, gruppe=False),
         "pseudonym-01": patient_q(sb, "Meier", "Erna", "01"), "pseudonym-02": patient_q(sb, "Meier", "Erna", "02"),
         "pseudonym-00": patient_q(sb, "Meier", "Erna", "00"), "pseudonym-ohne-name": patient_q(sb, None, None, "01"),
         "sonderzeichen": patient_q(sb, "Müller-Lüdenscheidt", "Jörg Éric"), "apostroph": patient_q(sb, "O'Brien", "Seán")}
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        futs = {n: pool.submit(run, a, n, q, wd) for n, q in Q.items()}
        R = {n: f.result() for n, f in futs.items()}

    def namen(n): p = patient(R[n]); return p.get("name") if p else None

    print("== Name der Person")
    check("P-01 Storyboard 2 (Meier, Erna): name wie im erwarteten Bundle, use official, keine Meldung", R["beide"]["rc"] == 0 and namen("beide") == ex_name and not R["beide"]["issues"], str(namen("beide")) + str(R["beide"]["issues"]))
    check("P-02 nur Nachname: official, family, kein given", R["nur-nachname"]["rc"] == 0 and namen("nur-nachname") == [{"use": "official", "family": "Meier"}], str(namen("nur-nachname")))
    check("P-02 nur Vorname: official, given, kein family", R["nur-vorname"]["rc"] == 0 and namen("nur-vorname") == [{"use": "official", "given": ["Erna"]}], str(namen("nur-vorname")))
    check("P-03 weder Nachname noch Vorname: kein name am Patient, Exit 0", R["ohne-beide"]["rc"] == 0 and patient(R["ohne-beide"]) is not None and "name" not in patient(R["ohne-beide"]), str(namen("ohne-beide")))
    check("P-03 ohne Gruppe Patientendaten: kein name, Exit 0", R["ohne-gruppe"]["rc"] == 0 and patient(R["ohne-gruppe"]) is not None and "name" not in patient(R["ohne-gruppe"]), str(namen("ohne-gruppe")))
    print("\n== Pseudonym verwendet (5056)")
    check("P-04 Code 01: use anonymous, family und given bleiben", R["pseudonym-01"]["rc"] == 0 and namen("pseudonym-01") == [{"use": "anonymous", "family": "Meier", "given": ["Erna"]}], str(namen("pseudonym-01")))
    for n in ("pseudonym-02", "pseudonym-00"):
        check(f"P-05 {n}: use official", R[n]["rc"] == 0 and namen(n) == [{"use": "official", "family": "Meier", "given": ["Erna"]}], str(namen(n)))
    check("P-06 Pseudonym 01 ohne Name: kein name (nichts zu kennzeichnen), Exit 0", R["pseudonym-ohne-name"]["rc"] == 0 and "name" not in (patient(R["pseudonym-ohne-name"]) or {}), str(namen("pseudonym-ohne-name")))
    print("\n== Zeichen")
    check("P-07 Umlaute, Bindestrich, Leerzeichen im Vornamen bleiben erhalten", namen("sonderzeichen") == [{"use": "official", "family": "Müller-Lüdenscheidt", "given": ["Jörg Éric"]}], str(namen("sonderzeichen")))
    check("P-07 Apostroph bleibt erhalten", namen("apostroph") == [{"use": "official", "family": "O'Brien", "given": ["Seán"]}], str(namen("apostroph")))
    check("P-90 kein Lauf mit Exit 2 oder 3", all(r["rc"] in (0, 1) for r in R.values()), str({k: r["rc"] for k, r in R.items() if r["rc"] not in (0, 1)}))
    print(f"\nPASS {len(passed)}, FAIL {len(failed)}, ABW {len(abw)}")
    for n in abw: print("  ABW", n)
    sys.exit(1 if failed else 0)


main()
