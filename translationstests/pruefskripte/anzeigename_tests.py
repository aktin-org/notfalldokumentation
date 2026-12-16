#!/usr/bin/env python3
"""Prueft die Warnung DISPLAY_MISMATCH der Runtime: Ein Anzeigename im Coding der QuestionnaireResponse, der vom Anzeigenamen
desselben Codes im geladenen CodeSystem abweicht, wird gemeldet (Warnung), mit --strict-display als Fehler.
Die CodeSystems werden aus dem Paket in einen Ordner entpackt und der Runtime als --resources uebergeben.
Aufruf: python3 anzeigename_tests.py --base <translationstests> --maps <Ordner> --conceptmaps <Ordner> --package <package.tgz>
        --jar <fml-runtime.jar> [--extra-cp <Ordner>] [--work <Ordner>]
Voraussetzung: ein Jar, das die Pruefung enthaelt (Neubau nach A-008) oder ein Klassenordner mit --extra-cp."""
import argparse, copy, json, os, subprocess, sys, tarfile, tempfile

MAIN = "http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung"
passed, failed = [], []

def check(name, ok, detail=""):
    (passed if ok else failed).append(name)
    print(("PASS  " if ok else "FAIL  ") + name + ("" if ok else f"   [{detail}]"))

def codings(q):
    """Alle Codings in Antworten, in Dokumentreihenfolge: (linkId, Coding)."""
    out = []
    def walk(items):
        for it in items:
            for a in it.get("answer", []):
                if "valueCoding" in a: out.append((it["linkId"], a["valueCoding"]))
                walk(a.get("item", []))
            walk(it.get("item", []))
    walk(q["item"])
    return out

def run(a, name, q, cs, extra=(), mit_cs=True):
    wd = a.work
    qp, op, rp = (os.path.join(wd, f"{name}.{x}") for x in ("qr.json", "out.json", "rep.json"))
    for p in (op, rp):
        if os.path.exists(p): os.remove(p)
    json.dump(q, open(qp, "w", encoding="utf-8"), ensure_ascii=False)
    cmd = ["java", "-cp", (a.extra_cp + os.pathsep if a.extra_cp else "") + a.jar, "org.example.fmlrt.Main", "transform", "--map", MAIN,
           "--source", qp, "--resources", a.maps, "--resources", a.conceptmaps] + (["--resources", cs] if mit_cs else []) + list(extra) + ["--out", op, "--report", rp]
    cp = subprocess.run(cmd, capture_output=True, text=True, timeout=300)
    rep = json.load(open(rp, encoding="utf-8")) if os.path.exists(rp) else None
    iss = [((i.get("details") or {}).get("text"), i["severity"], i.get("diagnostics", "")) for i in (rep or {}).get("issue", []) if i.get("diagnostics") != "No issues."]
    return {"rc": cp.returncode, "out": os.path.exists(op), "issues": iss, "err": cp.stderr[-300:]}

def dm(r): return [i for i in r["issues"] if i[0] == "DISPLAY_MISMATCH"]

def main():
    ap = argparse.ArgumentParser()
    for k in ("base", "maps", "conceptmaps", "package", "jar"): ap.add_argument("--" + k, required=True)
    ap.add_argument("--extra-cp", default=""); ap.add_argument("--work", default="")
    a = ap.parse_args()
    a.work = a.work or tempfile.mkdtemp(prefix="anzeige_"); os.makedirs(a.work, exist_ok=True)
    cs = os.path.join(a.work, "codesystems"); os.makedirs(cs, exist_ok=True)
    with tarfile.open(a.package) as t:
        n = 0
        for m in t.getmembers():
            base = os.path.basename(m.name)
            if m.isfile() and base.startswith("CodeSystem-") and base.endswith(".json"):
                open(os.path.join(cs, base), "wb").write(t.extractfile(m).read()); n += 1
    print(f"{n} CodeSystems aus dem Paket entpackt")
    sb = json.load(open(os.path.join(a.base, "aktin-sm-prae-episodenzusammenfassung", "input", "QuestionnaireResponse-storyboard2.json"), encoding="utf-8"))

    def mit(aend):
        q = copy.deepcopy(sb)
        aend(codings(q))
        return q
    def setze(i, display):
        def f(cs_):
            if display is None: cs_[i][1].pop("display", None)
            else: cs_[i][1]["display"] = display
        return f
    gender = next(i for i, (l, c) in enumerate(codings(sb)) if l == "Geschlecht")
    print("== Ausgangslage")
    r = run(a, "A-sb2", sb, cs)
    check("A-01 Storyboard 2 mit den Anzeigenamen des Paketes: Exit 0, keine Meldung", r["rc"] == 0 and not r["issues"], str(r["issues"]) + r["err"])

    print("\n== Abweichender Anzeigename")
    r = run(a, "A-falsch", mit(setze(gender, "maennlich")), cs)
    m = dm(r)
    check("A-02 falscher Anzeigename: Exit 0, Ergebnis geschrieben, genau eine Warnung DISPLAY_MISMATCH", r["rc"] == 0 and r["out"] and len(m) == 1 and m[0][1] == "warning", str(r["issues"]) + r["err"])
    check("A-02 die Meldung nennt Code, System, falschen und richtigen Anzeigenamen sowie die linkId", len(m) == 1 and all(x in m[0][2] for x in ("'02'", "aktin-cs-geschlecht-des-patienten", "'maennlich'", "'weiblich'", "Geschlecht")), m[0][2] if m else "")
    r2 = run(a, "A-strict", mit(setze(gender, "maennlich")), cs, ["--strict-display"])
    check("A-03 mit --strict-display: Exit 1, kein Ergebnis, Fehler DISPLAY_MISMATCH", r2["rc"] == 1 and not r2["out"] and [i[1] for i in dm(r2)] == ["error"], str(r2["issues"]) + r2["err"])
    r3 = run(a, "A-aus", mit(setze(gender, "maennlich")), cs, ["--no-display-check"])
    check("A-04 mit --no-display-check: Exit 0, keine Meldung", r3["rc"] == 0 and not r3["issues"], str(r3["issues"]))
    r = run(a, "A-leerzeichen", mit(setze(gender, "  weiblich ")), cs)
    check("A-05 nur Leerzeichen am Rand oder doppelt: keine Meldung", r["rc"] == 0 and not r["issues"], str(r["issues"]))
    r = run(a, "A-ohne-display", mit(setze(gender, None)), cs)
    check("A-06 Coding ohne display: keine Meldung", r["rc"] == 0 and not dm(r), str(r["issues"]))
    r = run(a, "A-grossklein", mit(setze(gender, "Weiblich")), cs)
    check("A-07 Gross- und Kleinschreibung weicht ab: Meldung (der Vergleich ist genau)", len(dm(r)) == 1, str(r["issues"]))

    print("\n== Grenzen der Pruefung")
    def fremd(cs_):
        cs_[gender][1]["system"] = "http://example.org/unbekannt"; cs_[gender][1]["display"] = "egal"
    r = run(a, "A-fremdes-system", mit(fremd), cs)
    check("A-08 System ohne geladenes CodeSystem: keine Meldung (die Pruefung kann nichts beurteilen)", not dm(r), str(r["issues"]))
    def fremdcode(cs_):
        cs_[gender][1]["code"] = "77"; cs_[gender][1]["display"] = "egal"
    r = run(a, "A-fremder-code", mit(fremdcode), cs)
    check("A-09 Code, den das CodeSystem nicht kennt: keine Meldung DISPLAY_MISMATCH (ein unbekannter Code ist ein anderer Befund)", not dm(r), str(r["issues"]))
    r = run(a, "A-ohne-codesystems", mit(setze(gender, "maennlich")), cs, mit_cs=False)
    check("A-10 ohne geladene CodeSystems: keine Meldung, Exit 0", r["rc"] == 0 and not dm(r), str(r["issues"]) + r["err"])
    GS = "http://aktin.org/fhir/CodeSystem/aktin-cs-geschlecht-des-patienten"
    def zusatz(n, system, code, prefix):
        """Haengt ein Item mit unbekannter linkId an (kein Modul liest es), das n Codings mit falschem Anzeigenamen traegt."""
        q = copy.deepcopy(sb)
        q["item"].append({"linkId": "ZusatzfeldOhneModul", "answer": [{"valueCoding": {"system": system, "code": code, "display": f"{prefix} {i}"}} for i in range(n)]})
        return q
    r = run(a, "A-viele", zusatz(30, GS, "02", "falsch"), cs)
    texte = [i[2] for i in dm(r)]
    check("A-11 dreissig falsche Anzeigenamen: 25 einzelne Meldungen plus eine Sammelzeile (5 weitere), Exit 0", r["rc"] == 0 and len(texte) == 26 and texte[-1].startswith("5 further display text"), f"{len(texte)} Meldungen; {texte[-1][:80] if texte else ''}")
    r = run(a, "A-sonderwert", zusatz(1, "http://aktin.org/fhir/CodeSystem/aktin-cs-augen-oeffnen", "-1", "irgendwas"), cs)
    check("A-12 Sonderwert -1 mit anderem Anzeigenamen als im CodeSystem: eine Meldung (die Pruefung gilt fuer jeden Code des CodeSystems)", len(dm(r)) == 1, str(r["issues"]))

    print(f"\nPASS {len(passed)}, FAIL {len(failed)}")
    sys.exit(1 if failed else 0)

main()
