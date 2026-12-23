#!/usr/bin/env python3
"""Pruefung des Hauptskripts aktin-sm-prae-episodenzusammenfassung mit der fml-runtime.

Aufruf:
  python3 aktin_hauptskript_tests.py --base <.../translationstests> --jar <fml-runtime-0.1.0.jar>
         [--package <.../output/package.tgz>] [--extra-cp <Ordner>] [--work <Ordner>] [--jobs 4]

Der Einstieg ist immer das Hauptskript. Die Module werden ueber 'imports' geladen.
Die Skripte im Repository werden nicht veraendert. Fuer zwei bekannte Schwaechen der HAPI-Engine
entsteht im Arbeitsordner eine Kopie mit Umgehung (siehe PATCHES). Sobald ein Skript im Repository
die Umgehung nicht mehr braucht, meldet der Lauf das als BEFUND.

Ausgabe: PASS / FAIL je Pruefung; ABW = bekannte Abweichung (schlaegt nicht fehl, solange sie
unveraendert vorliegt); BEFUND = Information. Exit 0, wenn keine FAIL-Zeile auftritt.
"""
import argparse, collections, concurrent.futures, copy, glob, json, os, re, shutil, subprocess, sys, tarfile

HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import docnorm  # noqa: E402
from linkids import lid  # noqa: E402

MAIN = "http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung"
L = lid  # linkId = Feldname der Spezifikation (translationstests/linkid-feldnamen.json)
GENDER_CM = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-geschlecht"
results = collections.Counter()

# Umgehungen: (Datei, alter Text, neuer Text, Bezeichnung)
PATCHES = [
    ("aktin-sm-prae-episodenzusammenfassung.map",
     "bundle.timestamp = zeit \"zeitstempel\";",
     "bundle.timestamp = create('instant') as ts, ts.value = cast(zeit, 'string') \"zeitstempel\";",
     "Zeitstempel: dateTime auf instant"),
    ("aktin-sm-prae-medikation.map",
     "grund.value = cast('unknown', 'code') \"zeitpunktUnbekannt\"",
     "grund.value = create('code') as unbekannt, unbekannt.value = 'unknown' \"zeitpunktUnbekannt\"",
     "cast nach code"),
]

def say(kind, name, detail=""):
    results[kind] += 1
    print(f"{kind:6s} {name}" + (f"  ({detail})" if detail else ""))
def check(name, cond, detail=""): say("PASS" if cond else "FAIL", name, "" if cond else detail)
def known(name, cond, text):
    say("ABW" if cond else "FAIL", name, text if cond else "Das bekannte Verhalten liegt nicht mehr vor: " + text)

class Runner:
    def __init__(self, jar, extra_cp, work, jobs):
        self.cp = (extra_cp + os.pathsep if extra_cp else "") + jar
        self.work, self.jobs, self.res = work, jobs, {}
    def _run(self, s):
        out = f"{self.work}/out/{s['key']}.json"; rep = f"{self.work}/out/{s['key']}.report.json"
        cmd = ["java", "-cp", self.cp, "org.example.fmlrt.Main", "transform", "--map", MAIN, "--source", s["qr"],
               "--out", out, "--report", rep, *s.get("extra", [])]
        for r in s["resources"]: cmd += ["--resources", r]
        p = subprocess.run(cmd, capture_output=True, text=True)
        err = "\n".join(l for l in p.stderr.splitlines() if not l.startswith("Picked up"))
        issues = []
        if os.path.exists(rep):
            for i in json.load(open(rep, encoding="utf-8")).get("issue", []):
                issues.append(((i.get("details") or {}).get("text") or i.get("code"), i["severity"], i.get("diagnostics", "")))
        # Die Beispiel-QuestionnaireResponse minimal hat Medikationsgaben, aber keine Zeiten 5043/5049: Das Modul meldet das seit I-006 (eigene Meldung je Lauf).
        basis = [i for i in issues if i[0] == "SCRIPT_LOG" and i[2].startswith(BASIS_HINWEIS)]
        issues = [i for i in issues if i not in basis]
        return s["key"], dict(rc=p.returncode, out=out if os.path.exists(out) else None, err=err, issues=issues, basis=basis)
    def run_all(self, specs):
        os.makedirs(f"{self.work}/out", exist_ok=True)
        with concurrent.futures.ThreadPoolExecutor(self.jobs) as ex:
            for k, v in ex.map(self._run, specs): self.res[k] = v
    def __getitem__(self, k): return self.res[k]

BASIS_HINWEIS = "Alarmierung (5043) oder Patientenübergabe (5049) fehlt"

def bundle(r): return json.load(open(r["out"], encoding="utf-8")) if r["out"] else {"entry": []}
def types(r): return [e["resource"]["resourceType"] for e in bundle(r).get("entry", [])]
def errs(r): return sorted(t for t, sev, _ in r["issues"] if sev == "error")
HINWEIS_LEER = False   # gesetzt in main(): das Hauptskript enthaelt die Gruppe HinweisLeeresDokument (VI-43, VI-44)
def r_ok(r): return r["rc"] == 0 and not [1 for _, sev, _ in r["issues"] if sev == "error"]
def silent(r): return r["rc"] == 0 and not [1 for _, sev, _ in r["issues"] if sev in ("error", "warning")]
def hinweise(r): return sorted(d for t, sev, d in r["issues"] if t == "SCRIPT_LOG" and sev == "information")
def warnungen(r): return sorted(d for t, sev, d in r["issues"] if t == "SCRIPT_LOG" and sev == "warning")
def nur_warnung(r, anfang): w = warnungen(r); return r_ok(r) and len(w) == 1 and w[0].startswith(anfang) and len(r["issues"]) == 1
def nur_hinweis(r, anfang): h = hinweise(r); return r["rc"] == 0 and silent(r) and len(h) == 1 and h[0].startswith(anfang) and len(r["issues"]) == 1

def make_inputs(src_path, d):
    src = json.load(open(src_path, encoding="utf-8")); os.makedirs(d, exist_ok=True)
    save = lambda n, q: json.dump(q, open(f"{d}/{n}.json", "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    top = lambda q, n: [i for i in q["item"] if i["linkId"] == L(n)][0]
    rm = lambda q, n: q.__setitem__("item", [i for i in q["item"] if i["linkId"] != L(n)])
    def sub(q, t, n): x = top(q, t); x["item"] = [i for i in x["item"] if i["linkId"] != L(n)]
    v = {}
    v["completed"] = copy.deepcopy(src); v["completed"]["status"] = "completed"
    v["ohne-medikation"] = copy.deepcopy(src); rm(v["ohne-medikation"], 5199)
    v["ohne-befunde"] = copy.deepcopy(src); rm(v["ohne-befunde"], 5074); rm(v["ohne-befunde"], 5206)
    v["leer"] = copy.deepcopy(src); v["leer"]["item"] = []
    v["ohne-5007"] = copy.deepcopy(src); sub(v["ohne-5007"], 5001, 5007)
    v["ohne-5004"] = copy.deepcopy(src); sub(v["ohne-5004"], 5001, 5004)
    v["ohne-5051"] = copy.deepcopy(src); rm(v["ohne-5051"], 5051)
    v["ohne-authored"] = copy.deepcopy(src); del v["ohne-authored"]["authored"]
    v["authored-datum"] = copy.deepcopy(src); v["authored-datum"]["authored"] = "2024-01-16"
    v["geschlecht-07"] = copy.deepcopy(src); top(v["geschlecht-07"], 5051)["item"][0]["answer"][0]["valueCoding"]["code"] = "07"
    v["medikament-9999iv"] = copy.deepcopy(src)
    top(v["medikament-9999iv"], 5199)["item"][0]["item"][0]["answer"][0]["valueCoding"]["code"] = "9999iv"
    ther = lambda q: top(q, 5199)
    def setcode(q, code, which):
        g = ther(q)["item"][which]
        g["item"][0]["answer"][0]["valueCoding"]["code"] = code
    q = copy.deepcopy(src); t = ther(q); t["item"] = [t["item"][2], t["item"][0], t["item"][1]]; v["R-01"] = q
    q = copy.deepcopy(src); t = ther(q); g = copy.deepcopy(t["item"][0]); g["item"][1]["answer"][0]["valueString"] = "0,2 mg"; t["item"].insert(1, g); v["R-02"] = q
    q = copy.deepcopy(src); t = ther(q); t["item"][0]["item"] = t["item"][0]["item"][:1]; v["R-03"] = q
    q = copy.deepcopy(src); t = ther(q); t["item"][2]["item"] = t["item"][2]["item"][:1]; v["R-04"] = q
    q = copy.deepcopy(src); sub(q, 5074, 5095); v["R-06"] = q
    q = copy.deepcopy(src); q["item"].append({"linkId": "9.9.9.unbekannt", "text": "Unbekanntes Item", "answer": [{"valueString": "x"}]}); v["F-05"] = q
    q = copy.deepcopy(src); setcode(q, "1498iv", 0); v["F-06"] = q
    q = copy.deepcopy(src); setcode(q, "1902iv", 0); v["F-06b"] = q
    q = copy.deepcopy(src); setcode(q, "1497xx", 1); v["F-06c"] = q
    q = copy.deepcopy(src); setcode(q, "999999", 2); v["F-07"] = q
    q = copy.deepcopy(src); setcode(q, "999999", 0); v["F-07b"] = q
    def nur999(q, mit_infusion, mit_vorbehandlung):
        t = ther(q); g = copy.deepcopy(t["item"][0]); g["item"] = g["item"][:1]; g["item"][0]["answer"][0]["valueCoding"]["code"] = "999999"
        neu = [g]
        if mit_infusion:
            h = copy.deepcopy(t["item"][2]); h["item"] = h["item"][:1]; h["item"][0]["answer"][0]["valueCoding"]["code"] = "999999"; neu.append(h)
        if mit_vorbehandlung: neu.append(t["item"][1])
        t["item"] = neu
    q = copy.deepcopy(src); nur999(q, False, False); v["N-01a"] = q
    q = copy.deepcopy(src); nur999(q, True, False); v["N-01b"] = q
    q = copy.deepcopy(src); nur999(q, False, True); v["N-01c"] = q
    for c in ["01", "02", "03", "04", "05", "98", "-1", "99"]:
        q = copy.deepcopy(src); top(q, 5074)["item"][0]["answer"][0]["valueCoding"]["code"] = c; v["R-05_" + c] = q
    for k, q in v.items(): save(k, q)
    return {k: f"{d}/{k}.json" for k in v}

def integrity(name, b):
    es = b.get("entry", [])
    urls = [e.get("fullUrl") for e in es]
    ok_url = all(e.get("fullUrl") == "urn:uuid:" + e["resource"].get("id", "?") for e in es)
    refs = [m for m in re.findall(r'"reference": "(urn:uuid:[^"]+)"', json.dumps(b))]
    check(f"{name}: fullUrl = urn:uuid:<id>, Composition zuerst, Typ document",
          ok_url and es and es[0]["resource"]["resourceType"] == "Composition" and b.get("type") == "document")
    check(f"{name}: alle {len(refs)} Verweise urn:uuid zeigen auf Eintraege des Bundles",
          all(r in urls for r in refs), str([r for r in refs if r not in urls][:2]))

def package_checks(pkg, base, mapsdir=None, cmdir=None):
    mapsdir = mapsdir or f"{base}/minimal/maps"; cmdir = cmdir or f"{base}/minimal/conceptmaps"
    print("\n== S0 mit package.tgz")
    t = tarfile.open(pkg); rd = lambda n: json.load(t.extractfile("package/" + n))
    q = rd("Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.json"); items = {}
    def walk(its):
        for i in its: items[i["linkId"]] = i; walk(i.get("item", []))
    walk(q["item"])
    used = set()
    for f in glob.glob(f"{mapsdir}/*.map"):
        used |= set(re.findall(r"linkId = '([A-Za-z0-9_-]+)'", open(f, encoding="utf-8").read()))
    check("S0 die Skripte nennen linkIds (Feldnamen); ein leerer Fund hiesse, dass die Suche ins Leere laeuft", len(used) > 0, f"{len(used)} gefunden in {mapsdir}")
    check(f"S0 alle {len(used)} gelesenen linkIds stehen im Questionnaire", used <= set(items), str(sorted(used - set(items))[:3]))
    leaves = [l for l, i in items.items() if not i.get("item")]
    read = [l for l in leaves if l in used]
    print(f"BEFUND Das Questionnaire hat {len(leaves)} Antwort-Items, die Skripte lesen {len(read)}; "
          f"{len(leaves) - len(read)} Items gehen heute ohne Meldung verloren.")
    angewendet = set()
    for f in glob.glob(f"{mapsdir}/*.map"):
        angewendet |= set(re.findall(r"http://aktin\.org/fhir/ConceptMap/[A-Za-z0-9_.-]+", open(f, encoding="utf-8").read()))
    for cmf in sorted(glob.glob(f"{cmdir}/ConceptMap-*.json")):
        cm = json.load(open(cmf, encoding="utf-8")); nm = os.path.basename(cmf)[11:-5]
        anw = cm.get("url") in angewendet
        by_src = collections.defaultdict(set)
        for g in cm["group"]: by_src[g["source"]] |= {e["code"] for e in g["element"]}
        for src, have in by_src.items():
            cs = src.rsplit("/", 1)[-1]
            try: d = rd(f"CodeSystem-{cs}.json")
            except KeyError:
                if "-lm-" in cs: say("BEFUND", f"S0 {nm}: Quelle {cs} ist ein Logical Model, kein CodeSystem; nicht geprüft")
                elif anw: say("FAIL", f"S0 {nm}: CodeSystem {cs} fehlt im Paket")
                else: say("BEFUND", f"S0 {nm}: CodeSystem {cs} fehlt im Paket; die ConceptMap wird von keinem Modul angewendet")
                continue
            codes = set()
            def cw(cc):
                for c in cc: codes.add(c["code"]); cw(c.get("concept", []))
            cw(d.get("concept", []))
            miss, extra = sorted(codes - have), sorted(have - codes)
            teil = TEILABBILDUNG.get(nm)
            if anw and teil:
                praefix, wache, mapdatei = teil
                geschuetzt = wache in open(f"{mapsdir}/{mapdatei}", encoding="utf-8").read()
                req = {c for c in codes if c.startswith(praefix)}
                miss, extra = sorted(req - have), sorted(have - codes)
                check(f"S0 {nm} <- {cs}: jeder Code mit Praefix {praefix} hat einen Eintrag ({len(req)} von {len(codes)} Codes), das Modul begrenzt die Anwendung mit {wache}",
                      geschuetzt and not miss and not extra, f"Wache in {mapdatei}: {geschuetzt}; ohne Eintrag {miss[:3]}, nicht im CodeSystem {extra[:3]}")
            elif anw:
                check(f"S0 {nm} <- {cs}: jeder Code des CodeSystems hat einen Eintrag ({len(codes)} Codes)", not miss and not extra,
                      f"ohne Eintrag {miss[:3]}, nicht im CodeSystem {extra[:3]}")
            elif miss or extra:
                print(f"BEFUND {nm} <- {cs}: wird von keinem Modul angewendet; ohne Eintrag {miss[:3]} ({len(miss)}), nicht im CodeSystem {extra[:3]} ({len(extra)})")
        multi = [(g["source"].rsplit("/", 1)[-1], e["code"]) for g in cm["group"] for e in g["element"] if len({t_.get("code") for t_ in e.get("target", [])}) > 1]
        if anw:
            check(f"S0 {nm}: kein Quellcode mit mehreren Zielen", not multi, f"{len(multi)} Quellcodes, zum Beispiel {multi[:3]}")
        elif multi:
            print(f"BEFUND {nm}: wird von keinem Modul angewendet; {len(multi)} Quellcodes mit mehreren Zielen ergaeben bei Anwendung AMBIGUOUS, zum Beispiel {multi[:3]} (I-009, Frage 2)")
        unm = sorted({e["code"] for g in cm["group"] for e in g["element"] if all((t_.get("equivalence") or t_.get("relationship")) in ("unmatched", "disjoint") for t_ in e.get("target", [{"equivalence": "unmatched"}]))})
        if unm: print(f"BEFUND {nm}: {len(unm)} Elemente ohne Ziel ({', '.join(unm[:4])}{', ...' if len(unm) > 4 else ''})")
        eq = collections.Counter((t_.get("equivalence") or t_.get("relationship")) for g in cm["group"] for e in g["element"] for t_ in e.get("target", []))
        print(f"BEFUND {nm}: Aequivalenzen {dict(eq)}")

# ConceptMaps, die ein Modul bewusst nur auf einen Teil der Codes anwendet: Name -> (Praefix der Codes, Wache im Skript, Skriptdatei)
TEILABBILDUNG = {"aktin-cm-prae-verdachtsdiagnosen-schweregrad": ("2", "startsWith('2')", "aktin-sm-prae-verdachtsdiagnosen.map")}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--base", required=True); ap.add_argument("--jar", required=True)
    ap.add_argument("--package", default=""); ap.add_argument("--extra-cp", default="")
    ap.add_argument("--maps", default=""); ap.add_argument("--conceptmaps", default="")
    ap.add_argument("--work", default="aktin-hauptskript-work"); ap.add_argument("--jobs", type=int, default=4)
    a = ap.parse_args()
    base, work = os.path.abspath(a.base), os.path.abspath(a.work)
    shutil.rmtree(work, ignore_errors=True); os.makedirs(work)
    mini = f"{base}/minimal"; sb = f"{base}/aktin-sm-prae-episodenzusammenfassung"
    cms = os.path.abspath(a.conceptmaps) if a.conceptmaps else f"{mini}/conceptmaps"
    mapsdir = os.path.abspath(a.maps) if a.maps else f"{mini}/maps"
    global HINWEIS_LEER
    HINWEIS_LEER = "HinweisLeeresDokument" in open(f"{mapsdir}/aktin-sm-prae-episodenzusammenfassung.map", encoding="utf-8").read()
    # Kopien der Skripte: Original, nur Zeitstempel umgangen, beide umgangen
    maps = {k: f"{work}/maps-{k}" for k in ("orig", "p1", "p2")}
    for k, d in maps.items(): shutil.copytree(mapsdir, d)
    maps["ref"] = f"{work}/maps-ref"; shutil.copytree(mapsdir, maps["ref"])
    REF_OLD = "abschnitt.entry as verweis, verweis.reference = append('urn:uuid:', kennung)"
    REF_NEW = "abschnitt.entry = create('Reference') as verweis, verweis.reference = append('urn:uuid:', kennung)"
    n_ref = 0
    for fn in ("aktin-sm-prae-medikation.map", "aktin-sm-prae-befunde.map", "aktin-sm-prae-bewusstseinslage.map"):
        pp = f"{maps['ref']}/{fn}"
        if not os.path.exists(pp): continue
        tt = open(pp, encoding="utf-8").read(); n_ref += tt.count(REF_OLD)
        open(pp, "w", encoding="utf-8").write(tt.replace(REF_OLD, REF_NEW))
    for idx, (fn, old, new, what) in enumerate(PATCHES):
        txt = open(f"{mapsdir}/{fn}", encoding="utf-8").read()
        if old not in txt:
            print(f"BEFUND Umgehung '{what}' nicht noetig: der Text steht nicht mehr in {fn}"); continue
        for k in (("p1", "p2") if idx == 0 else ("p2",)):
            p = f"{maps[k]}/{fn}"
            t_ = open(p, encoding="utf-8").read().replace(old, new)
            open(p, "w", encoding="utf-8").write(t_)
    v = make_inputs(f"{mini}/input/QuestionnaireResponse-minimal.json", f"{work}/inputs")
    R = Runner(a.jar, a.extra_cp, work, a.jobs)
    P = [maps["p2"], cms]
    mq = f"{mini}/input/QuestionnaireResponse-minimal.json"
    S = lambda key, q, res=None, extra=(): dict(key=key, qr=q, resources=res or P, extra=list(extra))
    skip = f"{work}/skip.txt"; open(skip, "w").write(f"{GENDER_CM} skip\n")
    APP_CM = "http://aktin.org/fhir/ConceptMap/aktin-cm-medikamente-applikationsweg"
    skipapp = f"{work}/skipapp.txt"; open(skipapp, "w").write(f"{APP_CM} skip\n")
    fx = f"{work}/cm-ohne-1001iv"; shutil.copytree(cms, fx)
    fp = f"{fx}/ConceptMap-aktin-cm-medikamente-applikationsweg.json"; cmj = json.load(open(fp, encoding="utf-8"))
    for g_ in cmj["group"]: g_["element"] = [e_ for e_ in g_["element"] if e_["code"] != "1001iv"]
    json.dump(cmj, open(fp, "w", encoding="utf-8"), ensure_ascii=False)
    PX = [maps["p2"], fx]
    specs = [S("O-01", mq, [maps["orig"], cms]), S("O-02", mq, [maps["p1"], cms]),
             S("M-01", mq), S("M-03", mq),
             S("D-01", f"{sb}/input/QuestionnaireResponse-storyboard2.json"),
             S("D-03b", v["geschlecht-07"], extra=["--override-file", skip])]
    xmlq = f"{mini}/input/QuestionnaireResponse-minimal.xml"
    if os.path.exists(xmlq): specs.append(S("M-02", xmlq, extra=["--source-format", "xml"]))
    specs += [S("V-" + k, p) for k, p in v.items()]
    specs += [S("M-05", mq, [maps["ref"], cms])]
    specs += [S("F-02", v["medikament-9999iv"], extra=["--on-unmapped", "passthrough"]),
              S("F-03", mq, PX), S("F-04", mq, PX, ["--override-file", skipapp])]
    R.run_all(specs)

    print("== Hauptskript, Originalskripte aus dem Repository")
    o1 = R["O-01"]
    if o1["rc"] == 0: say("BEFUND", "O-01 Das Hauptskript laeuft ohne Umgehung durch; die Umgehungen sind nicht mehr noetig")
    else: known("O-01 Zeitstempel: Original bricht ab", o1["rc"] == 1 and "Instant" in o1["err"], "Unable to convert Element to Instant")
    o2 = R["O-02"]
    if o2["rc"] == 0: say("BEFUND", "O-02 Nach der Umgehung des Zeitstempels laeuft das Medikationsmodul ohne Umgehung")
    else: known("O-02 cast nach code: Medikationsmodul bricht ab", "cast to code not yet supported" in o2["err"], "cast('unknown', 'code') nicht unterstuetzt")

    print("\n== Hauptskript, Testfall minimal (mit Umgehung)")
    h1 = R["M-01"]
    check("M-01 Lauf ohne Meldung (exit 0, No issues)", h1["rc"] == 0 and not errs(h1), h1["err"][:200])
    exp = docnorm.load(f"{mini}/expected/Bundle-minimal.json")
    d = docnorm.diff(exp, bundle(h1))
    check("M-01 Dokument = erwartetes Bundle (alle Pfade, Verweise strukturell)", not d, "; ".join(d[:3]))
    check("M-03 Zweiter Lauf liefert dasselbe Dokument (nur Kennungen anders)", not docnorm.diff(bundle(h1), bundle(R["M-03"])))
    if "M-02" in R.res:
        dx = docnorm.diff(bundle(h1), bundle(R["M-02"]))
        check("M-02 QuestionnaireResponse als XML liefert dasselbe Dokument wie JSON", R["M-02"]["rc"] == 0 and not dx, "; ".join(dx[:3]) or R["M-02"]["err"][:200])
    else: print("BEFUND M-02 uebersprungen: QuestionnaireResponse-minimal.xml fehlt")
    integrity("M-01", bundle(h1))
    c = R["V-completed"]; dd = docnorm.diff(bundle(h1), bundle(c))
    check("M-04 Status completed: Composition.status final, sonst unveraendert",
          c["rc"] == 0 and dd == ["/entry[0]/resource/status: preliminary -> final"], "; ".join(dd[:3]))

    print("\n== Abschnitte und Bezugsressourcen")
    t = types(R["V-ohne-medikation"])
    check("L-01 ohne Medikation: kein Abschnitt Medikation, keine Medication-Ressourcen",
          R["V-ohne-medikation"]["rc"] == 0 and not [x for x in t if x.startswith("Medication")] and
          [s["title"] for s in bundle(R["V-ohne-medikation"])["entry"][0]["resource"]["section"]] == ["Befunde"])
    t = types(R["V-ohne-befunde"])
    check("L-01 ohne Befunde: kein Abschnitt Befunde, keine Observation",
          R["V-ohne-befunde"]["rc"] == 0 and "Observation" not in t and
          [s["title"] for s in bundle(R["V-ohne-befunde"])["entry"][0]["resource"]["section"]] == ["Medikation"])
    e = R["V-leer"]
    comp = bundle(e)["entry"][0]["resource"]
    if HINWEIS_LEER:
        sec = comp.get("section", [])
        check("L-01 leere QuestionnaireResponse: Composition, Patient, Encounter und genau ein Abschnitt Hinweise ohne Eintraege, mit Text",
              e["rc"] == 0 and types(e) == ["Composition", "Patient", "Encounter"] and len(sec) == 1 and sec[0]["title"] == "Hinweise"
              and "entry" not in sec[0] and "keine Angaben" in sec[0]["text"]["div"], str(sec)[:200])
        check("L-01 leere QuestionnaireResponse: die Warnung zum leeren Dokument steht im Bericht (SCRIPT_LOG, warning)",
              any(w.startswith("Die QuestionnaireResponse enthält keine Angaben") for w in warnungen(e)), str(warnungen(e)))
        check("L-01 leere QuestionnaireResponse: Einsatznummer und Geschlecht als information, Projekt-ID als warning",
              [h.split(" fehlt")[0] for h in hinweise(e)] == ["Einsatznummer (5007)", "Geschlecht (5054)"] and any(w.startswith("Projekt-ID (5004) fehlt") for w in warnungen(e)),
              str(e["issues"]))
    else:
        check("L-01 leere QuestionnaireResponse: nur Composition, Patient, Encounter, kein Abschnitt",
              e["rc"] == 0 and types(e) == ["Composition", "Patient", "Encounter"] and "section" not in comp)
        check("L-01 leere QuestionnaireResponse: Meldungen zu Einsatznummer, Projekt-ID und Geschlecht (information)",
              e["rc"] == 0 and silent(e) and [h.split(" fehlt")[0] for h in hinweise(e)] == ["Einsatznummer (5007)", "Geschlecht (5054)", "Projekt-ID (5004)"], str(hinweise(e)))
        known("L-01 leere QuestionnaireResponse: kein Hinweis, dass das Dokument keinen Inhalt (keine Befunde, keine Medikation) hat",
              not [h for h in hinweise(e) if "Befund" in h and "Abschnitt" in h or "Medikation" in h], "kein Abschnitt, keine Meldung zum Inhalt (VI-43, VI-44)")

    print("\n== Storyboard 2")
    s = R["D-01"]
    check("D-01 Lauf ohne Fehler (exit 0)", s["rc"] == 0 and not errs(s), s["err"][:200])
    ts = collections.Counter(types(s))
    check("D-01 neunundzwanzig Ressourcen wie im erwarteten Bundle: Composition, Patient, Encounter, Organization, EpisodeOfCare, 22 Observation, 1 Condition, 1 MedicationAdministration",
          ts == collections.Counter({"Composition": 1, "Patient": 1, "Encounter": 1, "Organization": 1, "EpisodeOfCare": 1, "Observation": 22, "Condition": 1, "MedicationAdministration": 1}), str(dict(ts)))
    check("D-01 Storyboard 2 ohne jede Meldung (vollstaendige Angaben)", not [i for i in s["issues"] if i[0] != "informational"], str(s["issues"])[:200])
    integrity("D-01", bundle(s))
    ex = docnorm.load(f"{sb}/expected/Bundle-storyboard2.json")
    check(f"D-01 Anzahl Ressourcen gleich dem erwarteten Bundle ({len(ex['entry'])})", len(bundle(s)["entry"]) == len(ex["entry"]), str(len(bundle(s)["entry"])))
    # Teilvergleich: nur die Bezugsressourcen, die das Hauptskript vollstaendig erzeugt
    KEEP = {"Patient", "Encounter", "Organization", "EpisodeOfCare", "Condition"}
    def part(bd): return {**bd, "entry": [e for e in bd["entry"] if e["resource"]["resourceType"] in KEEP]}
    dpart = docnorm.diff(part(ex), part(bundle(s)))
    check("D-01b Bezugsressourcen und Verdachtsdiagnose (Patient, Encounter, Organization, EpisodeOfCare, Condition) gleich dem erwarteten Bundle", not dpart, str(dpart)[:300])

    # D-01c: jede Observation des Ergebnisses gegen die Observation mit gleichem Code und gleichen Kategorien im erwarteten Bundle
    def okey(x):
        c = x["code"]["coding"][0]
        return (c["system"], c["code"], tuple(sorted(k["coding"][0]["code"] for k in x.get("category", []))))
    def one(x): return {"resourceType": "Bundle", "entry": [{"fullUrl": "x", "resource": x}]}
    exo, reo = {}, {}
    for e_ in ex["entry"]:
        if e_["resource"]["resourceType"] == "Observation": exo.setdefault(okey(e_["resource"]), []).append(e_["resource"])
    for e_ in bundle(s)["entry"]:
        if e_["resource"]["resourceType"] == "Observation": reo.setdefault(okey(e_["resource"]), []).append(e_["resource"])
    gleich, abw, fehlt = [], [], []
    for k, lst in reo.items():
        if k not in exo or len(exo[k]) != len(lst): fehlt.append(k); continue
        for a_, b_ in zip(exo[k], lst):
            (abw if docnorm.diff(one(a_), one(b_), lenient=True) else gleich).append(k)
    check(f"D-01c {len(gleich)} der {sum(len(v) for v in reo.values())} Observations gleich dem erwarteten Bundle (mit GCS-Komponenten und Pupillen)", not abw and not fehlt and not [k for k in exo if k not in reo], f"abweichend {abw}, ohne Gegenstueck {fehlt}, im Ergebnis fehlend {[k for k in exo if k not in reo]}")
    gcs = [o for o in reo.get(("http://loinc.org", "9269-2", ("erstbefund", "survey")), [])] or [o for k, v in reo.items() if k[1] == "9269-2" for o in v if any(c.get("component") for c in [o])]
    check("D-01c Erstbefund Glasgow Coma Scale traegt drei Komponenten (Augenoeffnen, verbal, Motorik)", len(gcs) == 1 and len(gcs[0].get("component", [])) == 3, str([len(o.get("component", [])) for o in gcs]))

    # D-01d: Composition (Abschnittstext ausgenommen, IB-10) und Medikationsgabe gegen das erwartete Bundle, Codings als Menge
    KEEP2 = {"Composition", "MedicationAdministration"}
    def part2(bd): return {**bd, "entry": [e for e in bd["entry"] if e["resource"]["resourceType"] in KEEP2]}
    dpart2 = docnorm.diff(part2(ex), part2(bundle(s)), lenient=True)
    check("D-01d Composition (ohne Abschnittstext) und Medikationsgabe gleich dem erwarteten Bundle (Codings als Menge)", not dpart2, str(dpart2)[:300])

    print("\n== Fehlerpfade")
    g = R["V-geschlecht-07"]
    check("D-03 unbekannter Geschlechtscode: exit 1, UNMAPPED, kein Ergebnis", g["rc"] == 1 and errs(g) == ["UNMAPPED"] and g["out"] is None, str(g["issues"])[:150])
    g8 = R["D-03b"]
    check("D-03b mit Ausnahme (skip) fuer die Geschlechts-ConceptMap: exit 0, Patient ohne gender",
          g8["rc"] == 0 and "gender" not in bundle(g8)["entry"][1]["resource"] and any(sev == "information" for _, sev, _ in g8["issues"]), str(g8["issues"])[:150])
    m = R["V-medikament-9999iv"]
    check("F-01 unbekannter Medikamentencode 9999iv: exit 1, 3 mal UNMAPPED, kein Ergebnis", m["rc"] == 1 and errs(m) == ["UNMAPPED"] * 3 and m["out"] is None, str(errs(m)))

    print("\n== Randfaelle der Module (Eingaben aus minimal abgeleitet)")
    sections = lambda r: [x_["title"] for x_ in bundle(r)["entry"][0]["resource"].get("section", [])]
    def meds(r, code=None):
        return [x for x in (e_["resource"] for e_ in bundle(r).get("entry", [])) if x["resourceType"] == "MedicationAdministration"
                and (code is None or code in [c_["code"] for c_ in x["medicationCodeableConcept"]["coding"]])]
    def obs(r, kat):
        return [x for x in (e_["resource"] for e_ in bundle(r).get("entry", [])) if x["resourceType"] == "Observation"
                and kat in [c_["code"] for k_ in x["category"] for c_ in k_["coding"]]]
    r1 = R["V-R-01"]
    check("R-01 Infusionsgruppe vor der Medikamentengruppe: dieselben Ressourcen", r1["rc"] == 0 and docnorm.same_resources(bundle(h1), bundle(r1)))
    check("R-01 Reihenfolge der Eintraege folgt der Reihenfolge in der QuestionnaireResponse (von Kai am 16.12.2026 als gewollt bestaetigt)",
          r1["rc"] == 0 and types(r1) != types(h1), "Infusion steht vor der Fentanyl-Gabe und der Vorbehandlung")
    r2 = R["V-R-02"]
    check("R-02 zwei Gaben 1001iv mit eigener Dosis, Infusion bleibt bei 500 ml",
          r2["rc"] == 0 and sorted(x["dosage"]["text"] for x in meds(r2)) == ["0,1 mg", "0,2 mg", "500 ml"], str([x.get("dosage") for x in meds(r2)]))
    r3 = R["V-R-03"]
    check("R-03 Gabe ohne Dosis: Gabe entsteht ohne dosage.text, keine Meldung",
          silent(r3) and meds(r3, "1001iv") and "text" not in (meds(r3, "1001iv")[0].get("dosage") or {}))
    r4 = R["V-R-04"]
    check("R-04 Infusion ohne Menge: Gabe entsteht ohne dosage.text, keine Meldung",
          silent(r4) and meds(r4, "3002iv") and "text" not in (meds(r4, "3002iv")[0].get("dosage") or {}))
    ok5, bad5 = True, []
    for c in ["01", "02", "03", "04", "05", "98", "-1", "99"]:
        rr = R["V-R-05_" + c]; ob = obs(rr, "erstbefund") if rr["rc"] == 0 else []
        if len(ob) != 1: ok5 = False; bad5.append(c); continue
        o = ob[0]; has_v = "valueCodeableConcept" in o; has_d = "dataAbsentReason" in o
        if has_v == has_d: ok5 = False; bad5.append(c)
        if c in ("-1", "99") and not has_d: ok5 = False; bad5.append(c)
        if c not in ("-1", "99") and not has_v: ok5 = False; bad5.append(c)
    check("R-05 je Code von aktin-cs-bewusstseinslage entweder Wert oder dataAbsentReason, nie beides, nie keines", ok5, str(bad5))
    r6 = R["V-R-06"]
    qauth = docnorm.load(f"{base}/minimal/input/QuestionnaireResponse-minimal.json")["authored"]
    o6 = obs(r6, "erstbefund")
    check("R-06 ohne Zeitpunkt des Erstbefunds: effectiveDateTime = authored der QuestionnaireResponse, exit 0",
          r6["rc"] == 0 and len(o6) == 1 and o6[0].get("effectiveDateTime") == qauth, str(o6[0].get("effectiveDateTime") if o6 else None))
    check("R-06b ohne Zeitpunkt des Erstbefunds: genau eine Meldung zu 5095 (information)", nur_hinweis(r6, "Zeitpunkt Erstbefund (5095) fehlt"), str(r6["issues"])[:200])
    f5 = R["V-F-05"]
    check("F-05 Item mit unbekannter linkId: Ergebnis wie M-01, keine Meldung", silent(f5) and not docnorm.diff(bundle(h1), bundle(f5)))
    f1 = R["V-medikament-9999iv"]
    f2 = R["F-02"]
    check("F-02 Durchreichen: exit 0, drei Warnungen PASSTHROUGH, Originalcode steht in der Ausgabe",
          f2["rc"] == 0 and [t_ for t_, sev, _ in f2["issues"] if sev == "warning"] == ["PASSTHROUGH"] * 3 and
          all(c_["code"] == "9999iv" for c_ in meds(f2, "9999iv")[0]["medicationCodeableConcept"]["coding"]), str(f2["issues"])[:150])
    f3 = R["F-03"]
    check("F-03 ConceptMap Applikationsweg ohne 1001iv: exit 1, ein Fehler UNMAPPED, kein Ergebnis",
          f3["rc"] == 1 and errs(f3) == ["UNMAPPED"] and "applikationsweg" in f3["issues"][0][2] and f3["out"] is None, str(f3["issues"])[:150])
    f4 = R["F-04"]
    check("F-04 wie F-03 mit Ausnahme (skip) nur fuer den Applikationsweg: Gabe ohne route, Information SKIPPED, Infusion behaelt route",
          f4["rc"] == 0 and [t_ for t_, sev, _ in f4["issues"] if sev == "information"] == ["SKIPPED"] and
          "route" not in meds(f4, "1001iv")[0].get("dosage", {}) and "route" in meds(f4, "3002iv")[0]["dosage"], str(f4["issues"])[:150])
    def codings(x): return {c_["system"].rsplit("/", 1)[-1]: c_["code"] for c_ in x["medicationCodeableConcept"]["coding"]}
    def stmts(r): return [e_["resource"] for e_ in bundle(r).get("entry", []) if e_["resource"]["resourceType"] == "MedicationStatement"]
    for key, code, atc, sct in [("F-06", "1498iv", "N", "255632006"), ("F-06b", "1902iv", "H02AB", "419933005")]:
        rr = R["V-" + key]; g_ = meds(rr, code)
        check(f"{key} Medikament {code} (frueher mehrere Ziele): exit 0, keine Meldung, ATC {atc}, Wirkstoff {sct}",
              rr["rc"] == 0 and not errs(rr) and len(g_) == 1 and codings(g_[0]).get("atc") == atc and codings(g_[0]).get("sct") == sct, str(rr["issues"])[:150] or str(rr["err"])[:150])
    rr = R["V-F-06c"]; st_ = stmts(rr)
    check("F-06c Vorbehandlung 1497xx (frueher mehrere Ziele): exit 0, keine Meldung, ATC N",
          rr["rc"] == 0 and not errs(rr) and len(st_) == 1 and codings(st_[0]).get("atc") == "N", str(rr["issues"])[:150])
    base_n = len(meds(h1))
    f7 = R["V-F-07"]
    check("F-07 Infusion 999999: exit 0, keine Meldung, keine Gabe fuer 999999, die Medikamentengabe bleibt",
          f7["rc"] == 0 and not errs(f7) and len(meds(f7)) == base_n - 1 and not meds(f7, "999999") and "Medikation" in sections(f7), str(f7["issues"])[:150])
    f7b = R["V-F-07b"]
    check("F-07b Medikament 999999: exit 0, keine Meldung, keine Gabe fuer 999999, die Infusion bleibt",
          f7b["rc"] == 0 and not errs(f7b) and len(meds(f7b)) == base_n - 1 and not meds(f7b, "999999") and meds(f7b, "3002iv"), str(f7b["issues"])[:150])
    for key, txt in [("N-01a", "nur 999999 als Medikament"), ("N-01b", "999999 als Medikament und als Infusion")]:
        nn = R["V-" + key]
        check(f"{key} {txt}: exit 0, kein Abschnitt Medikation, keine Medication-Ressource",
              nn["rc"] == 0 and not errs(nn) and "Medikation" not in sections(nn) and not meds(nn) and not stmts(nn) and "Befunde" in sections(nn), str(nn["issues"])[:150])
    nc = R["V-N-01c"]
    check("N-01c 999999 neben einer Vorbehandlung: Abschnitt Medikation bleibt, nur das MedicationStatement entsteht",
          nc["rc"] == 0 and "Medikation" in sections(nc) and not meds(nc) and len(stmts(nc)) == 1, str(nc["issues"])[:150])
    m5 = R["M-05"]
    if n_ref == 0:
        print("BEFUND M-05 entfaellt: die Form create('Reference') ist jetzt die Form der Originalskripte")
    else:
        check(f"M-05 Verweis im Abschnitt als create('Reference') ({n_ref} Stellen): Dokument = erwartetes Bundle",
              m5["rc"] == 0 and not errs(m5) and not docnorm.diff(exp, bundle(m5)), str(m5["err"])[:150])

    print("\n== Fehlende Angaben (bekannte Abweichungen)")
    n7 = R["V-ohne-5007"]; b = bundle(n7)
    check("D-04 ohne Einsatznummer: keine EpisodeOfCare, Encounter ohne identifier, genau eine Meldung zu 5007 (information)",
          nur_hinweis(n7, "Einsatznummer (5007) fehlt") and "EpisodeOfCare" not in types(n7) and "identifier" not in b["entry"][2]["resource"], str(n7["issues"])[:200])
    n4 = R["V-ohne-5004"]; b = bundle(n4)
    if HINWEIS_LEER:
        check("D-05 ohne Projekt-ID: keine Organization, Composition ohne author, genau eine Meldung zu 5004 (warning)",
              r_ok(n4) and [w for w in warnungen(n4) if w.startswith("Projekt-ID (5004) fehlt")] and len(n4["issues"]) == 1 and "Organization" not in types(n4) and "author" not in b["entry"][0]["resource"], str(n4["issues"])[:200])
    else:
        check("D-05 ohne Projekt-ID: keine Organization, Composition ohne author, genau eine Meldung zu 5004 (information)",
              nur_hinweis(n4, "Projekt-ID (5004) fehlt") and "Organization" not in types(n4) and "author" not in b["entry"][0]["resource"], str(n4["issues"])[:200])
    n5 = R["V-ohne-5051"]; p = bundle(n5)["entry"][1]["resource"]
    check("D-06 ohne Patientendaten: Patient ohne gender und birthDate, genau eine Meldung zu 5054 (information)",
          nur_hinweis(n5, "Geschlecht (5054) fehlt") and "gender" not in p and "birthDate" not in p, str(n5["issues"])[:200])
    print("BEFUND D-06 Das fehlende Geburtsdatum (5058) wird nicht gemeldet. Das ist gewollt: Es ist im Protokoll keine Pflichtangabe (I-005).")
    na = R["V-ohne-authored"]; b = bundle(na)
    if HINWEIS_LEER:
        check("D-07 ohne authored: Bundle ohne timestamp, Composition ohne date, genau eine Meldung zu authored (warning)",
              nur_warnung(na, "authored fehlt") and "timestamp" not in b and "date" not in b["entry"][0]["resource"], str(na["issues"])[:200])
    else:
        check("D-07 ohne authored: Bundle ohne timestamp, Composition ohne date, genau eine Meldung zu authored (information)",
              nur_hinweis(na, "authored fehlt") and "timestamp" not in b and "date" not in b["entry"][0]["resource"], str(na["issues"])[:200])
    nd = R["V-authored-datum"]
    if HINWEIS_LEER:
        check("D-08 authored nur als Datum: kein Bundle.timestamp, genau eine Meldung zu authored (warning)",
              nur_warnung(nd, "authored ohne Uhrzeit") and "timestamp" not in bundle(nd), str(nd["issues"])[:200] + " timestamp=" + str(bundle(nd).get("timestamp")))
    else:
        check("D-08 authored nur als Datum: kein Bundle.timestamp, genau eine Meldung zu authored (information)",
              nur_hinweis(nd, "authored ohne Uhrzeit") and "timestamp" not in bundle(nd), str(nd["issues"])[:200] + " timestamp=" + str(bundle(nd).get("timestamp")))
    check("M-07 minimal: Medikationsgaben ohne Alarmierung und Uebergabe: genau eine Meldung zur Einsatzzeit (information), sonst keine",
          h1["rc"] == 0 and len(h1["basis"]) == 1 and not h1["issues"], str(h1["basis"])[:200] + str(h1["issues"])[:100])

    if a.package: package_checks(a.package, base, mapsdir, cms)
    print(f"\nPASS {results['PASS']}, ABW {results['ABW']}, FAIL {results['FAIL']}")
    sys.exit(1 if results["FAIL"] else 0)

if __name__ == "__main__":
    main()
