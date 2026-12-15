"""Tests zur Versichertennummer (Feld 5065) im Hauptskript: nur eine GKV-Nummer wird zur Kennung der Person (VA-30).
Aufruf: python3 kvnr_tests.py --base <translationstests> --maps <input/maps> --conceptmaps <Ordner mit ConceptMap-*.json> --jar <fml-runtime.jar> [--extra-cp <Ordner>]
Zweite Haelfte (VA-36): Eine Nummer ohne GKV-Form erzeugt genau eine Meldung SCRIPT_LOG im Report (ohne --verbose), die Nummer selbst steht nicht
in der Meldung; mit GKV-Nummer und ohne Antwort entsteht keine Meldung.
"""
import argparse, copy, json, os, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from linkids import lid  # noqa: E402

MAIN = "http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung"
LINK = lid(5065)
KVZ10 = "http://fhir.de/sid/gkv/kvid-10"

def walk(items):
    for i in items:
        yield i
        yield from walk(i.get("item", []))

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--base", required=True); ap.add_argument("--maps", required=True)
    ap.add_argument("--conceptmaps", required=True); ap.add_argument("--jar", required=True); ap.add_argument("--extra-cp", default="")
    a = ap.parse_args()
    qr = json.load(open(f"{a.base}/aktin-sm-prae-episodenzusammenfassung/input/QuestionnaireResponse-storyboard2.json", encoding="utf-8"))
    work = tempfile.mkdtemp(prefix="kvnr-")
    # Fall: (Name, Wert für 5065 oder None = Feld ohne Antwort, None und "ohne-feld" = Feld fehlt, erwartet Kennung)
    faelle = [("E123456789", "E123456789", True), ("4711-PRIVAT", "4711-PRIVAT", False),
              ("kleinbuchstabe", "e123456789", False), ("zu-kurz", "E12345678", False),
              ("zu-lang", "E1234567890", False), ("ohne-antwort", None, False)]
    def lauf(f):
        name, wert, _ = f
        q = copy.deepcopy(qr)
        for i in walk(q["item"]):
            if i["linkId"] == LINK:
                if wert is None: i.pop("answer", None)
                else: i["answer"] = [{"valueString": wert}]
        qp, op = f"{work}/{name}.qr.json", f"{work}/{name}.out.json"
        json.dump(q, open(qp, "w", encoding="utf-8"), ensure_ascii=False)
        rp = f"{work}/{name}.report.json"
        cp = subprocess.run(["java", "-cp", (a.extra_cp + os.pathsep if a.extra_cp else "") + a.jar, "org.example.fmlrt.Main", "transform", "--map", MAIN,
                             "--source", qp, "--resources", a.maps, "--resources", a.conceptmaps, "--out", op, "--report", rp],
                            capture_output=True, text=True)
        b = json.load(open(op, encoding="utf-8")) if os.path.exists(op) else None
        logs = [i.get("diagnostics", "") for i in json.load(open(rp, encoding="utf-8")).get("issue", [])
                if (i.get("details") or {}).get("text") == "SCRIPT_LOG"] if os.path.exists(rp) else []
        return name, cp.returncode, b, logs, cp.stderr
    with ThreadPoolExecutor(3) as ex: res = list(ex.map(lauf, faelle))
    ok = True
    for (name, rc, b, logs, err), (_, wert, erwartet) in zip(res, faelle):
        if rc != 0 or b is None:
            print(f"FAIL  {name}: exit {rc}"); ok = False; continue
        pat = [e["resource"] for e in b["entry"] if e["resource"]["resourceType"] == "Patient"][0]
        ids = [i for i in pat.get("identifier", []) if i.get("system") == KVZ10]
        gut = (len(ids) == 1 and ids[0]["value"] == wert) if erwartet else not ids
        print(("PASS  " if gut else "FAIL  ") + f"{name}: {'Kennung KVZ10' if erwartet else 'keine Kennung'} (Exit {rc}, {len(ids)} Kennung)")
        ok &= gut
        # VA-36: Meldung zu einer Nummer ohne GKV-Form, im Report und auf stderr, auch ohne --verbose
        soll = 0 if erwartet or wert is None else 1
        gutlog = len(logs) == soll and all("Versichertennummer (5065)" in m and wert not in m for m in logs) and ((soll == 1) == ("[SCRIPT_LOG]" in err))
        print(("PASS  " if gutlog else "FAIL  ") + f"{name}: {soll} Meldung SCRIPT_LOG im Report, ohne die Nummer zu nennen ({len(logs)} gefunden)")
        ok &= gutlog
    print("\nALLE PRÜFUNGEN BESTANDEN" if ok else "\nPRÜFUNGEN FEHLGESCHLAGEN")
    sys.exit(0 if ok else 1)

if __name__ == "__main__":
    main()
