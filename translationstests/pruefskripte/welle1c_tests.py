#!/usr/bin/env python3
"""Prueft die Glasgow-Coma-Scale-Komponenten (D-02, VA-51) und die Pupillen (D-03, VA-54, VA-55) gegen abgeleitete Eingaben.
Aufruf: python3 welle1c_tests.py --base <translationstests> --maps <Ordner mit den Maps> --conceptmaps <Ordner mit ConceptMap-*.json>
        --jar <fml-runtime.jar> [--extra-cp <Ordner>] [--work <Ordner>]
Jede Eingabe entsteht aus Storyboard 2; der Fallname nennt die Abwandlung. Ein Fall, dessen Erwartung nicht aus der
Spezifikation folgt, sondern aus der Beschreibung in I-007, ist als solcher benannt."""
import argparse, concurrent.futures, copy, json, os, subprocess, sys, tempfile
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import docnorm
from linkids import lid

MAIN = "http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung"
CS = "http://aktin.org/fhir/CodeSystem/"
AUG, VERB, MOT = CS + "aktin-cs-augen-oeffnen", CS + "aktin-cs-beste-verbale-reaktion", CS + "aktin-cs-beste-motorische-reaktion"
PW, LR = CS + "aktin-cs-prae-pupillenweite", CS + "aktin-cs-lichtreaktion"
PWS, LRS = CS + "aktin-cs-pupillenweite-rechts", CS + "aktin-cs-lichtreaktion-rechts"
RECHTS, LINKS = "52378001", "16089004"
passed, failed, abw = [], [], []

def check(name, ok, detail=""):
    (passed if ok else failed).append(name)
    print(("PASS  " if ok else "FAIL  ") + name + ("" if ok else f"   [{detail}]"))

def bekannt(name, ist_bekannt, ok, detail=""):
    """Eine bekannte Abweichung: erfuellt = BEFUND (behoben), nicht erfuellt = ABW."""
    if ok: print(f"BEFUND {name}: erfuellt, die bekannte Abweichung besteht nicht mehr"); return
    abw.append(name); print(f"ABW    {name}  ({detail})")

def coding(system, code): return [{"valueCoding": {"system": system, "code": code}}]
def integer(v): return [{"valueInteger": v}]

def gruppe(q, nr, anlegen=True):
    for i in q["item"]:
        if i["linkId"] == lid(nr): return i
    if not anlegen: return None
    g = {"linkId": lid(nr), "item": []}; q["item"].append(g); return g

def setze(q, gnr, fnr, antwort):
    """antwort None entfernt das Feld."""
    g = gruppe(q, gnr)
    g["item"] = [f for f in g["item"] if f["linkId"] != lid(fnr)]
    if antwort is not None: g["item"].append({"linkId": lid(fnr), "answer": antwort})

def entferne_gruppe(q, nr): q["item"] = [i for i in q["item"] if i["linkId"] != lid(nr)]


def cases(sb):
    C = {}
    def neu(name, *aend):
        q = copy.deepcopy(sb)
        for f in aend: f(q)
        C[name] = q
    S = lambda g, f, a: (lambda q: setze(q, g, f, a))
    def gcs(aug=None, verb=None, mot=None, summe="same"):
        """aug, verb: Code oder None (Feld entfernt); mot: Liste von vier Codes oder None (alle vier Felder entfernt)."""
        f = [S(5074, 5096, coding(AUG, aug) if aug else None), S(5074, 5097, coding(VERB, verb) if verb else None)]
        for nr, c in zip((5098, 5099, 5100, 5101), mot or [None] * 4): f.append(S(5074, nr, coding(MOT, c) if c else None))
        if summe is None: f.append(S(5074, 5076, None))
        return f
    neu("G-SB2")
    neu("G-motorik-03-05-m1-02", *gcs("02", "03", ["03", "05", "-1", "02"]))
    neu("G-motorik-m1-99-m1-m1", *gcs("02", "03", ["-1", "99", "-1", "-1"]))
    neu("G-motorik-4xm1", *gcs("02", "03", ["-1", "-1", "-1", "-1"]))
    neu("G-motorik-4x99", *gcs("02", "03", ["99", "99", "99", "99"]))
    neu("G-augen-m1", *gcs("-1", "03", ["04"] * 4))
    neu("G-augen-99", *gcs("99", "03", ["04"] * 4))
    neu("G-verbal-m1", *gcs("02", "-1", ["04"] * 4))
    neu("G-verbal-99", *gcs("02", "99", ["04"] * 4))
    neu("G-ohne-motorik", *gcs("02", "03", None))
    neu("G-ohne-alles", *gcs(None, None, None))
    neu("G-ohne-summe", *gcs("02", "03", ["04"] * 4, summe=None))
    neu("G-motorik-05", *gcs("02", "03", ["05", "05", "05", "05"]))
    # Pupillen: Fall a bis c nach I-007b
    def pup(w=None, l=None, rw=None, lw=None, rl=None, ll=None):
        return [S(5074, 5092, coding(PW, w) if w else None), S(5074, 5093, coding(LR, l) if l else None),
                S(5074, 5107, coding(PWS, rw) if rw else None), S(5074, 5108, coding(PWS, lw) if lw else None),
                S(5074, 5109, coding(LRS, rl) if rl else None), S(5074, 5110, coding(LRS, ll) if ll else None)]
    neu("P-SB2")
    neu("P-a", *pup("04", "03", "03", "04", "00", "-1"))
    neu("P-b", *pup("05", "98", "00", None, None, None))
    neu("P-c", *pup("99", "-1", "01", None, None, None))
    neu("P-widerspruch", *pup("02", "00", "03", None, None, None))
    # seit I-008 (VI-40): Meldungen bei Widerspruch. Die Codes der Lichtreaktion laufen gegenlaeufig:
    # beide Augen 00 = prompt, 02 = keine; je Seite 00 = keine, 02 = prompt.
    neu("P-widerspruch-licht", *pup("02", "00", None, None, "00", None))
    neu("P-widerspruch-beides", *pup("02", "00", "03", None, "00", None))
    neu("P-kein-widerspruch", *pup("02", "00", "02", None, None, "02"))
    neu("P-kein-widerspruch-eng", *pup("01", "02", "01", "01", "00", "00"))
    neu("P-nur-seiten", *pup(None, None, "02", "03", "02", "01"))
    neu("P-beide-eng", *pup("01", "02", None, None, None, None))
    neu("P-anisokorie-ohne-seiten", *pup("04", "00", None, None, None, None))
    neu("P-ohne-alles", *pup())
    neu("P-entrundet-links", *pup(None, None, "02", "04", None, None))
    # VA-55: Abschnitt Befunde nur mit nicht abbildbaren Pupillenwerten, ohne Bewusstseinslage
    neu("P-abschnitt-nur-unmapped", *pup("05", "98", "00", None, None, None), S(5074, 5075, None), S(5206, 5207, None))
    # der Fall aus I-008: nur 5092 = 05 und 5093 = 98, ohne Feld je Seite
    neu("P-abschnitt-nur-beide-augen", *pup("05", "98", None, None, None, None), S(5074, 5075, None), S(5206, 5207, None))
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
    texte = [i.get("diagnostics", "") for i in (rep or {}).get("issue", []) if i.get("diagnostics") != "No issues."]
    return {"rc": cp.returncode, "out": out, "issues": iss, "texte": texte, "err": cp.stderr[-400:]}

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


def obs(r, code=None, cat=None):
    if not r["out"]: return []
    res = [e["resource"] for e in r["out"]["entry"] if e["resource"]["resourceType"] == "Observation"]
    def ok(o):
        cs = [c["code"] for c in o["code"]["coding"]]
        ks = [x["code"] for k in o.get("category", []) for x in k["coding"]]
        return (code is None or code in cs) and (cat is None or cat in ks)
    return [o for o in res if ok(o)]

def dar(o): return o.get("dataAbsentReason", {}).get("coding", [{}])[0].get("code")
def sections(r): return {s["title"]: len(s.get("entry", [])) for s in r["out"]["entry"][0]["resource"].get("section", [])} if r["out"] else {}
def comps(o):
    """Komponenten als Liste von (Code der Komponente, Wertcode oder 'dar:<Grund>')."""
    out = []
    for c in o.get("component", []):
        k = c["code"]["coding"][0]["code"]
        if "dataAbsentReason" in c: out.append((k, "dar:" + c["dataAbsentReason"]["coding"][0]["code"]))
        else: out.append((k, c["valueCodeableConcept"]["coding"][0]["code"]))
    return out
def seite(o): return {RECHTS: "rechts", LINKS: "links"}.get(o.get("bodySite", {}).get("coding", [{}])[0].get("code"), "ohne Seite")
def wert(o):
    if "dataAbsentReason" in o: return "dar:" + dar(o)
    cs = o.get("valueCodeableConcept", {}).get("coding", [])
    return cs[0]["code"] if cs else None
def je_seite(r, code): return sorted((seite(o), wert(o)) for o in obs(r, code, "erstbefund"))

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--base", required=True); ap.add_argument("--maps", required=True); ap.add_argument("--conceptmaps", required=True)
    ap.add_argument("--jar", required=True); ap.add_argument("--extra-cp", default=""); ap.add_argument("--work", default="")
    a = ap.parse_args()
    wd = a.work or tempfile.mkdtemp(prefix="welle1c_"); os.makedirs(wd, exist_ok=True)
    sb = json.load(open(os.path.join(a.base, "aktin-sm-prae-episodenzusammenfassung", "input", "QuestionnaireResponse-storyboard2.json"), encoding="utf-8"))
    C = cases(sb)
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        futs = {n: pool.submit(run, a, n, q, wd) for n, q in C.items()}
        R = {n: f.result() for n, f in futs.items()}
    cm = {}
    for fn in ("ConceptMap-aktin-cm-prae-gcs-motorik.json",):
        cm = json.load(open(os.path.join(a.conceptmaps, fn), encoding="utf-8"))
    ziel = {e["code"]: e["target"][0]["code"] for g in cm["group"] for e in g["element"] if e.get("target") and e["target"][0].get("code")}
    SCS = lambda n: [i for i in R[n]["issues"]]
    GE = lambda n: obs(R[n], "9269-2", "erstbefund")
    EYE, VER, MOTK = "9267-6", "9270-0", "9268-4"

    print("== Glasgow Coma Scale: Komponenten (D-02)")
    r = R["G-SB2"]; g = GE("G-SB2")
    check("G-01 Storyboard 2: Exit 0, keine Meldung", r["rc"] == 0 and not r["issues"], str(r["issues"]) + r["err"])
    check("G-01 Erstbefund hat drei Komponenten in der Reihenfolge Augen, verbal, Motorik", len(g) == 1 and [k for k, _ in comps(g[0])] == [EYE, VER, MOTK], str([comps(x) for x in g]))
    check("G-01 Motorik: vier mal 04 ergibt LA6566-9", len(g) == 1 and dict(comps(g[0])).get(MOTK) == ziel["04"] == "LA6566-9", str(comps(g[0])) if g else "")
    check("G-01 Summe 12 bleibt als Wert der Observation", len(g) == 1 and g[0]["valueQuantity"]["value"] == 12, str(g))
    ga = obs(r, "9269-2", "abschlussbefund")
    check("G-02 Abschlussbefund Glasgow Coma Scale hat keine Komponenten", len(ga) == 1 and not ga[0].get("component"), str(ga))
    g = GE("G-motorik-03-05-m1-02")
    check("G-03 Motorik 03, 05, -1, 02: bester Wert 05 ergibt LA6567-7", len(g) == 1 and dict(comps(g[0])).get(MOTK) == "LA6567-7" and R["G-motorik-03-05-m1-02"]["rc"] == 0, str([comps(x) for x in g]))
    g = GE("G-motorik-05")
    check("G-03b Motorik viermal 05: LA6567-7", len(g) == 1 and dict(comps(g[0])).get(MOTK) == "LA6567-7", str([comps(x) for x in g]))
    g = GE("G-motorik-m1-99-m1-m1")
    check("G-04 Motorik -1, 99, -1, -1: dataAbsentReason unknown (99 geht vor -1)", len(g) == 1 and dict(comps(g[0])).get(MOTK) == "dar:unknown", str([comps(x) for x in g]))
    g = GE("G-motorik-4xm1")
    check("G-05 Motorik viermal -1: dataAbsentReason not-performed", len(g) == 1 and dict(comps(g[0])).get(MOTK) == "dar:not-performed", str([comps(x) for x in g]))
    g = GE("G-motorik-4x99")
    check("G-05b Motorik viermal 99: dataAbsentReason unknown", len(g) == 1 and dict(comps(g[0])).get(MOTK) == "dar:unknown", str([comps(x) for x in g]))
    g = GE("G-augen-m1")
    check("G-06 Augenoeffnen -1: Komponente mit dataAbsentReason not-performed, die uebrigen bleiben", len(g) == 1 and dict(comps(g[0])).get(EYE) == "dar:not-performed" and dict(comps(g[0])).get(VER) not in (None,) and len(comps(g[0])) == 3, str([comps(x) for x in g]))
    g = GE("G-augen-99")
    check("G-06b Augenoeffnen 99: dataAbsentReason unknown", len(g) == 1 and dict(comps(g[0])).get(EYE) == "dar:unknown", str([comps(x) for x in g]))
    g = GE("G-verbal-m1")
    check("G-07 verbal -1: Komponente mit dataAbsentReason not-performed", len(g) == 1 and dict(comps(g[0])).get(VER) == "dar:not-performed", str([comps(x) for x in g]))
    g = GE("G-verbal-99")
    check("G-07b verbal 99: dataAbsentReason unknown", len(g) == 1 and dict(comps(g[0])).get(VER) == "dar:unknown", str([comps(x) for x in g]))
    g = GE("G-ohne-motorik")
    check("G-08 ohne die vier Motorik-Felder: genau zwei Komponenten (Augen, verbal)", len(g) == 1 and [k for k, _ in comps(g[0])] == [EYE, VER], str([comps(x) for x in g]))
    g = GE("G-ohne-alles")
    check("G-09 ohne alle Komponentenfelder: Observation mit Summe, keine Komponente", len(g) == 1 and not g[0].get("component") and g[0]["valueQuantity"]["value"] == 12, str(g))
    r = R["G-ohne-summe"]
    check("G-10 Komponenten ohne Summe (5076): keine Observation Glasgow Coma Scale (Erstbefund), Exit 0", r["rc"] == 0 and not GE("G-ohne-summe"), str(len(GE("G-ohne-summe"))))
    check("G-10 Komponenten ohne Summe: der Lauf meldet das (mindestens eine Meldung SCRIPT_LOG)", any(i[0] == "SCRIPT_LOG" for i in r["issues"]), str(r["issues"]) + str(r["texte"])[:200])
    for n in [k for k in R if k.startswith("G-")]:
        check(f"G-11 {n}: Exit 0, kein Fehler", R[n]["rc"] == 0 and not [i for i in R[n]["issues"] if i[1] == "error"], str(R[n]["issues"]) + R[n]["err"])

    print("\n== Pupillen (D-03)")
    r = R["P-SB2"]
    check("P-01 Storyboard 2 (5092 = 02, 5093 = 00): je Auge Weite mittelweit (420335002) und Lichtreaktion prompt (LA25441-9)",
          je_seite(r, "363953003") == [("links", "420335002"), ("rechts", "420335002")] and je_seite(r, "45832002") == [("links", "LA25441-9"), ("rechts", "LA25441-9")] and not r["issues"],
          str(je_seite(r, "363953003")) + str(je_seite(r, "45832002")) + str(r["issues"]))
    check("P-01 Storyboard 2: keine Pupillensymmetrie, keine Pupillenform", not obs(r, "301942005") and not obs(r, "363954009"))
    r = R["P-a"]
    check("P-02 Fall a: Weite rechts weit (188557000), links keine Weite", je_seite(r, "363953003") == [("rechts", "188557000")], str(je_seite(r, "363953003")))
    check("P-02 Fall a: Pupillenform links entrundet (LA19583-6)", je_seite(r, "363954009") == [("links", "LA19583-6")], str(je_seite(r, "363954009")))
    sy = obs(r, "301942005", "erstbefund")
    check("P-02 Fall a: Pupillensymmetrie Anisokorie (13045009)", len(sy) >= 1 and all(wert(o) == "13045009" for o in sy), str([(seite(o), wert(o)) for o in sy]))
    print(f"BEFUND P-02 Fall a: {len(sy)} Observation(s) Pupillensymmetrie, Seiten {sorted(seite(o) for o in sy)}")
    check("P-02 Fall a: Lichtreaktion rechts LA25442-7, links not-performed", je_seite(r, "45832002") == [("links", "dar:not-performed"), ("rechts", "LA25442-7")], str(je_seite(r, "45832002")))
    check("P-02 Fall a: genau eine Meldung zur Seitendifferenz (SCRIPT_LOG, information), Exit 0", r["rc"] == 0 and r["issues"] == [("SCRIPT_LOG", "information")], str(r["issues"]) + str(r["texte"]))
    r = R["P-b"]
    check("P-03 Fall b: keine Observation Pupillenweite, Lichtreaktion, Symmetrie oder Form", not any(obs(r, c, "erstbefund") for c in ("363953003", "45832002", "301942005", "363954009")), str([(o["code"]["coding"][0]["code"]) for o in obs(r, None, "erstbefund") if o["code"]["coding"][0]["code"] in ("363953003", "45832002", "301942005", "363954009")]))
    check("P-03 Fall b: drei Meldungen SCRIPT_LOG (information), Exit 0", r["rc"] == 0 and r["issues"] == [("SCRIPT_LOG", "information")] * 3, str(r["issues"]) + str(r["texte"]))
    r = R["P-c"]
    check("P-04 Fall c: Weite rechts eng (301939004) aus dem Feld je Seite, links unknown", je_seite(r, "363953003") == [("links", "dar:unknown"), ("rechts", "301939004")], str(je_seite(r, "363953003")))
    check("P-04 Fall c: Lichtreaktion beider Augen not-performed", je_seite(r, "45832002") == [("links", "dar:not-performed"), ("rechts", "dar:not-performed")], str(je_seite(r, "45832002")))
    check("P-04 Fall c: Exit 0, keine Meldung ausser SCRIPT_LOG", r["rc"] == 0 and all(i[0] == "SCRIPT_LOG" for i in r["issues"]), str(r["issues"]))
    r = R["P-nur-seiten"]
    check("P-05 nur Felder je Seite (02, 03, Licht 02, 01): Weite rechts mittel, links weit; Licht rechts LA25441-9, links LA24899-9",
          je_seite(r, "363953003") == [("links", "188557000"), ("rechts", "420335002")] and je_seite(r, "45832002") == [("links", "LA24899-9"), ("rechts", "LA25441-9")] and r["rc"] == 0, str(je_seite(r, "363953003")) + str(je_seite(r, "45832002")) + str(r["issues"]))
    r = R["P-beide-eng"]
    check("P-06 beidseits eng (01) und Licht 02 (keine): Weite 301939004 je Auge, Lichtreaktion LA25442-7 je Auge nach der Zuordnung 'beide Augen'",
          je_seite(r, "363953003") == [("links", "301939004"), ("rechts", "301939004")] and r["rc"] == 0, str(je_seite(r, "363953003")) + str(je_seite(r, "45832002")) + str(r["issues"]))
    r = R["P-anisokorie-ohne-seiten"]
    check("P-07 Anisokorie (04) ohne Felder je Seite: Pupillensymmetrie 13045009, keine Weite", any(wert(o) == "13045009" for o in obs(r, "301942005", "erstbefund")) and not obs(r, "363953003", "erstbefund") and r["rc"] == 0, str(je_seite(r, "301942005")) + str(r["issues"]))
    r = R["P-ohne-alles"]
    check("P-08 ohne jedes Pupillenfeld: keine Observation zu Pupillen, Exit 0, keine Meldung", r["rc"] == 0 and not any(obs(r, c, "erstbefund") for c in ("363953003", "45832002", "301942005", "363954009")) and not r["issues"], str(r["issues"]))
    r = R["P-entrundet-links"]
    check("P-09 Weite rechts 02, links 04 (entrundet): Weite rechts mittel, Pupillenform links LA19583-6, keine Weite links", je_seite(r, "363953003") == [("rechts", "420335002")] and je_seite(r, "363954009") == [("links", "LA19583-6")], str(je_seite(r, "363953003")) + str(je_seite(r, "363954009")))
    r = R["P-widerspruch"]
    check("P-10 Widerspruch zwischen beiden Augen (02 mittelweit) und Feld je Seite (rechts 03 weit): genau eine Meldung (SCRIPT_LOG, information)", r["issues"] == [("SCRIPT_LOG", "information")], str(r["issues"]) + str(r["texte"])[:300])
    check("P-10 Widerspruch: je Seite fuehrt das Feld je Seite (rechts weit 188557000, links mittelweit 420335002)", je_seite(r, "363953003") == [("links", "420335002"), ("rechts", "188557000")] and r["rc"] == 0, str(je_seite(r, "363953003")))

    r = R["P-widerspruch-licht"]
    check("P-11 Lichtreaktion: beide Augen 00 (prompt) gegen rechts 00 (keine): genau eine Meldung, das Feld je Seite fuehrt (rechts LA25442-7)", r["issues"] == [("SCRIPT_LOG", "information")] and ("rechts", "LA25442-7") in je_seite(r, "45832002"), str(r["issues"]) + str(je_seite(r, "45832002")))
    r = R["P-widerspruch-beides"]
    check("P-12 Widerspruch bei Weite und bei Lichtreaktion: zwei Meldungen", r["issues"] == [("SCRIPT_LOG", "information")] * 2, str(r["issues"]))
    r = R["P-kein-widerspruch"]
    check("P-13 beide Augen 02 (mittelweit) und rechts 02 (mittelweit), beide Augen 00 (prompt) und links 02 (prompt): keine Meldung", not r["issues"] and r["rc"] == 0, str(r["issues"]) + str(r["texte"])[:300])
    r = R["P-kein-widerspruch-eng"]
    check("P-14 beidseits eng (01) und je Seite eng (01), Licht beide Augen 02 (keine) und je Seite 00 (keine): keine Meldung", not r["issues"] and r["rc"] == 0, str(r["issues"]) + str(r["texte"])[:300])

    print("\n== Abschnitt Befunde (VA-55, seit I-008 und Kais Entscheidung: ohne Eintraege entfaellt der Abschnitt)")
    r = R["P-abschnitt-nur-unmapped"]; s = sections(r)
    print(f"BEFUND VA-55 Abschnitte im Ergebnis: {s}")
    check("A-01 nur nicht abbildbare Pupillenwerte, keine Bewusstseinslage: Exit 0", r["rc"] == 0, r["err"] + str(r["issues"]))
    check("A-01 der Abschnitt Befunde fehlt im Ergebnis (kein Abschnitt ohne Eintraege)", "Befunde" not in s and not any(n == 0 for n in s.values()), str(s))
    check("A-01 je nicht abbildbarem Pupillenwert eine Meldung im Bericht (5092 = 05, 5093 = 98, 5107 = 00: drei SCRIPT_LOG, information)", r["issues"] == [("SCRIPT_LOG", "information")] * 3, str(r["issues"]))
    r = R["P-abschnitt-nur-beide-augen"]; s = sections(r)
    check("A-02 nur 5092 = 05 und 5093 = 98: Exit 0, kein Abschnitt Befunde, zwei Meldungen (SCRIPT_LOG, information)", r["rc"] == 0 and "Befunde" not in s and r["issues"] == [("SCRIPT_LOG", "information")] * 2, str(s) + str(r["issues"]))
    print(f"Profilpruefung mit validate_bundles.sh, Ausgabe {os.path.join(wd, 'P-abschnitt-nur-unmapped.out.json')}")

    print("\n== Ergebnis"); allr = [n for n, r_ in R.items() if r_["rc"] not in (0, 1)]
    check("C-90 kein Lauf mit Exit 2 oder 3", not allr, str(allr))
    print(f"\nPASS {len(passed)}, ABW {len(abw)}, FAIL {len(failed)}")
    sys.exit(1 if failed else 0)

main()
