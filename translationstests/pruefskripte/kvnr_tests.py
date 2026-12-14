"""Tests zur Versichertennummer (Feld 5065) im Hauptskript: nur eine GKV-Nummer wird zur Kennung der Person (VA-30).
Aufruf: python3 kvnr_tests.py --base <translationstests> --maps <input/maps> --conceptmaps <Ordner mit ConceptMap-*.json> --jar <fml-runtime.jar>
"""
import argparse, copy, json, os, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

MAIN = "http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung"
LINK = "2.16.840.1.113883.2.6.60.9.2.5065"
KVZ10 = "http://fhir.de/sid/gkv/kvid-10"

def walk(items):
    for i in items:
        yield i
        yield from walk(i.get("item", []))

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--base", required=True); ap.add_argument("--maps", required=True)
    ap.add_argument("--conceptmaps", required=True); ap.add_argument("--jar", required=True)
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
        cp = subprocess.run(["java", "-jar", a.jar, "transform", "--map", MAIN, "--source", qp, "--resources", a.maps,
                             "--resources", a.conceptmaps, "--out", op], capture_output=True, text=True)
        b = json.load(open(op, encoding="utf-8")) if os.path.exists(op) else None
        return name, cp.returncode, b
    with ThreadPoolExecutor(3) as ex: res = list(ex.map(lauf, faelle))
    ok = True
    for (name, rc, b), (_, wert, erwartet) in zip(res, faelle):
        if rc != 0 or b is None:
            print(f"FAIL  {name}: exit {rc}"); ok = False; continue
        pat = [e["resource"] for e in b["entry"] if e["resource"]["resourceType"] == "Patient"][0]
        ids = [i for i in pat.get("identifier", []) if i.get("system") == KVZ10]
        gut = (len(ids) == 1 and ids[0]["value"] == wert) if erwartet else not ids
        print(("PASS  " if gut else "FAIL  ") + f"{name}: {'Kennung KVZ10' if erwartet else 'keine Kennung'} (Exit {rc}, {len(ids)} Kennung)")
        ok &= gut
    print("\nALLE PRÜFUNGEN BESTANDEN" if ok else "\nPRÜFUNGEN FEHLGESCHLAGEN")
    sys.exit(0 if ok else 1)

if __name__ == "__main__":
    main()
