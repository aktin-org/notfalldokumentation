#!/usr/bin/env python3
"""Prüft die Stufe der Meldungen aus `log`: Text mit dem Präfix "WARNUNG:" steht als warning im Bericht (Präfix entfernt),
jeder andere Text als information. Setzt eine Runtime mit dieser Änderung voraus (LocalTransformerServices, A-009b).
Aufruf: python3 log_warnung_tests.py --jar <fml-runtime.jar> [--extra-cp <Ordner>] [--work <Ordner>]"""
import argparse, json, os, subprocess, sys

MAP = """map "http://example.org/fhir/StructureMap/log-warnung" = "logwarnung"
uses "http://hl7.org/fhir/StructureDefinition/QuestionnaireResponse" alias QuestionnaireResponse as source
uses "http://hl7.org/fhir/StructureDefinition/Bundle" alias Bundle as target

group Test(source qr : QuestionnaireResponse, target bundle : Bundle) {
  qr -> bundle.type = 'document' "typ";
  qr log ('WARNUNG: erste Meldung') "w1";
  qr log ('zweite Meldung') "i1";
  qr log ('WARNUNG:dritte Meldung ohne Leerzeichen') "w2";
  qr where (status = 'completed') log ('WARNUNG: nur mit Bedingung') "w3";
}
"""
QR = {"resourceType": "QuestionnaireResponse", "status": "in-progress"}
fails = 0
def check(name, cond, detail=""):
    global fails
    fails += 0 if cond else 1
    print(("PASS  " if cond else "FAIL  ") + name + ("" if cond else f"  ({detail})"))

def main():
    ap = argparse.ArgumentParser(); ap.add_argument("--jar", required=True); ap.add_argument("--extra-cp", default=""); ap.add_argument("--work", default="log-warnung-work")
    a = ap.parse_args(); os.makedirs(a.work, exist_ok=True)
    res = os.path.join(a.work, "maps"); os.makedirs(res, exist_ok=True)
    open(os.path.join(res, "log-warnung.map"), "w", encoding="utf-8").write(MAP)
    qp, op, rp = (os.path.join(a.work, n) for n in ("qr.json", "out.json", "rep.json"))
    json.dump(QR, open(qp, "w"))
    cp = (a.extra_cp + os.pathsep if a.extra_cp else "") + a.jar
    r = subprocess.run(["java", "-cp", cp, "org.example.fmlrt.Main", "transform", "--map", "http://example.org/fhir/StructureMap/log-warnung",
                        "--source", qp, "--resources", res, "--out", op, "--report", rp], capture_output=True, text=True, timeout=300)
    rep = json.load(open(rp, encoding="utf-8")) if os.path.exists(rp) else {"issue": []}
    iss = [(i["severity"], i.get("diagnostics", "")) for i in rep["issue"] if i.get("details", {}).get("text") == "SCRIPT_LOG"]
    check("LW-01 Lauf mit Exit 0", r.returncode == 0, r.stderr[-300:])
    check("LW-02 'WARNUNG: erste Meldung' steht als warning, ohne Präfix", ("warning", "erste Meldung") in iss, str(iss))
    check("LW-03 'WARNUNG:dritte Meldung ohne Leerzeichen' steht als warning, ohne Präfix", ("warning", "dritte Meldung ohne Leerzeichen") in iss, str(iss))
    check("LW-04 'zweite Meldung' steht als information", ("information", "zweite Meldung") in iss, str(iss))
    check("LW-05 die Meldung mit nicht erfüllter Bedingung fehlt", not [1 for _, d in iss if "nur mit Bedingung" in d], str(iss))
    check("LW-06 genau drei Meldungen aus log", len(iss) == 3, str(iss))
    print(f"\nPASS {6 - fails}, FAIL {fails}")
    sys.exit(1 if fails else 0)
main()
