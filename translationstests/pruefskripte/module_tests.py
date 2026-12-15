#!/usr/bin/env python3
"""Tests der Module Befunde und Verdachtsdiagnosen im Hauptskript (VA-33, VA-34).

Aufruf:
  python3 module_tests.py --base <translationstests> --maps <input/maps> --conceptmaps <Ordner mit ConceptMap-*.json>
                          --jar <fml-runtime.jar> [--extra-cp <Ordner>] [--work <Ordner>]

Je Feld des Moduls Befunde laeuft ein einziger Aufruf mit allen Codes der ConceptMap (und den Sonderwerten -1 und 99)
als Antworten desselben Felds. Die Erwartung entsteht aus der ConceptMap im Paket, nicht aus dem Skript:
  - regulaerer Code: Wert mit dem Code der Spezifikation und dem Ziel der ConceptMap (erstes Ziel); ohne Ziel nur der Code
  - -1 und 99: dataAbsentReason mit dem Ziel der zweiten Gruppe, kein Wert
Ausgabe: PASS/FAIL je Pruefung. Exit 0, wenn keine FAIL-Zeile auftritt.
"""
import argparse, collections, concurrent.futures, copy, json, os, re, subprocess, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from linkids import lid  # noqa: E402

MAIN = "http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung"
SICH = "http://aktin.org/fhir/CodeSystem/aktin-cs-ist-der-symptombeginn-gesichert-oder-geschaetzt"
JN = "http://aktin.org/fhir/CodeSystem/aktin-cs-unbekannt-ja-nein"
L = lid  # linkId = Feldname der Spezifikation
SPECIAL = ("-1", "99")
res = collections.Counter()


def say(kind, name, detail=""):
    res[kind] += 1
    print(f"{kind:5s} {name}" + (f"  ({detail})" if detail else ""))


def check(name, cond, detail=""):
    say("PASS" if cond else "FAIL", name, "" if cond else detail)


def walk(items):
    for i in items:
        yield i
        yield from walk(i.get("item", []))


def parse_map(text):
    """Feld -> (Gruppe, bodySite-Code oder None), Gruppe -> (Observation.code, ConceptMap-Name, Profilname)."""
    felder = {}
    # Das Feld steht seit I-005a mit dem Feldnamen als linkId im Skript, die Nummer steht im Namen der Regel ("feld5075").
    for m in re.finditer(r"gruppe\.item as feld where \(linkId = '([A-Za-z0-9_-]+)'\) then \{(.*?)\} \"feld(\d+)\";", text, re.S):
        nr, seg = m.group(3), m.group(2)
        if lid(nr) != m.group(1): say("FAIL", f"B-{nr} Feldname im Skript stimmt mit linkid-feldnamen.json ueberein", f"Skript: {m.group(1)}, Zuordnung: {lid(nr)}")
        g = re.search(r"antwort then (\w+)\(antwort, obs\) \"befund\"", seg)
        b = re.search(r"obs\.bodySite as ort, ort\.coding as c, c\.system = '[^']+', c\.code = '(\d+)'", seg)
        felder[nr] = (g.group(1) if g else None, b.group(1) if b else None)
    gruppen = {}
    for m in re.finditer(r"group (\w+)\(source antwort, target obs : Observation\) \{(.*?)\n\}", text, re.S):
        body = m.group(2)
        code = re.search(r"obs\.code as code, code\.coding as c, c\.system = '[^']+', c\.code = '(\d+)'", body)
        cm = re.search(r"/ConceptMap/(aktin-cm-prae-[\w-]+)'", body)
        prof = re.search(r"meta\.profile = '[^']*/(aktin-pr-prae-[\w-]+)'", body)
        gruppen[m.group(1)] = (code.group(1) if code else None, cm.group(1) if cm else None, prof.group(1) if prof else None)
    return felder, gruppen


def load_cm(cmdir, name):
    d = json.load(open(f"{cmdir}/ConceptMap-{name}.json", encoding="utf-8"))
    g0, g1 = d["group"][0], (d["group"][1] if len(d["group"]) > 1 else None)
    def ziele(el):
        return [t for t in el.get("target", []) if t.get("code")]
    reg = {e["code"]: ziele(e) for e in g0["element"]}
    son = {e["code"]: ziele(e) for e in g1["element"]} if g1 else {}
    return g0["source"], g0.get("target"), g0.get("targetVersion"), reg, g1, son


class Runner:
    def __init__(self, a):
        self.a, self.work = a, os.path.abspath(a.work)
        os.makedirs(self.work, exist_ok=True)
        self.cp = (a.extra_cp + os.pathsep if a.extra_cp else "") + a.jar

    def run(self, key, qr, extra=()):
        qp, op, rp = (f"{self.work}/{key}.qr.json", f"{self.work}/{key}.out.json", f"{self.work}/{key}.report.json")
        for p in (op, rp):
            if os.path.exists(p): os.remove(p)
        json.dump(qr, open(qp, "w", encoding="utf-8"), ensure_ascii=False)
        cmd = ["java", "-cp", self.cp, "org.example.fmlrt.Main", "transform", "--map", MAIN, "--source", qp,
               "--resources", self.a.maps, "--resources", self.a.conceptmaps, "--out", op, "--report", rp, *extra]
        p = subprocess.run(cmd, capture_output=True, text=True)
        issues = []
        if os.path.exists(rp):
            for i in json.load(open(rp, encoding="utf-8")).get("issue", []):
                issues.append(((i.get("details") or {}).get("text") or i.get("code"), i["severity"], i.get("diagnostics", "")))
        out = json.load(open(op, encoding="utf-8")) if os.path.exists(op) else None
        return dict(key=key, rc=p.returncode, out=out, issues=issues, err="\n".join(l for l in p.stderr.splitlines() if not l.startswith("Picked up")))


def resources(b, typ):
    return [e["resource"] for e in (b or {}).get("entry", []) if e["resource"]["resourceType"] == typ]


def kat(o):
    return {c["code"] for k in o.get("category", []) for c in k["coding"]}


def main():
    ap = argparse.ArgumentParser()
    for n in ("base", "maps", "conceptmaps", "jar"): ap.add_argument("--" + n, required=True)
    ap.add_argument("--extra-cp", default=""); ap.add_argument("--work", default="module-tests-work"); ap.add_argument("--jobs", type=int, default=4)
    a = ap.parse_args()
    base = os.path.abspath(a.base)
    mini = json.load(open(f"{base}/minimal/input/QuestionnaireResponse-minimal.json", encoding="utf-8"))
    sb2 = json.load(open(f"{base}/aktin-sm-prae-episodenzusammenfassung/input/QuestionnaireResponse-storyboard2.json", encoding="utf-8"))
    felder, gruppen = parse_map(open(f"{a.maps}/aktin-sm-prae-befunde.map", encoding="utf-8").read())
    R = Runner(a)

    def befund_qr(nr, antworten):
        q = copy.deepcopy(mini)
        g = [i for i in q["item"] if i["linkId"] == L(5074)][0]
        zeit = [i for i in g["item"] if i["linkId"] == L(5095)]
        g["item"] = zeit + [{"linkId": L(nr), "answer": antworten}]
        return q

    plan = []   # (key, nr, qr)
    cms = {}
    for nr in ("5077", "5079", "5089", "5090", "5091", "5103", "5104", "5105", "5106", "5113"):
        grp, body = felder.get(nr, (None, None))
        if grp is None:
            say("FAIL", f"B-{nr} Feld im Modul gefunden", "keine Gruppe im Skript"); continue
        _, cmname, _ = gruppen[grp]
        system, tsys, tver, reg, g1, son = load_cm(a.conceptmaps, cmname)
        cms[nr] = (grp, body, cmname, system, tsys, tver, reg, g1, son)
        codes = list(reg) if body is None else list(reg)[:3]
        sonder = list(SPECIAL) if g1 else []   # Felder ohne zweite Gruppe (Ja/Nein) kennen keine Sonderwerte
        ants = [{"valueCoding": {"system": system, "code": c}} for c in codes + sonder]
        plan.append((f"B-{nr}", nr, befund_qr(nr, ants)))

    # Fehler- und Sonderfaelle
    neuro_sys = cms["5077"][3]
    q_unbekannt = befund_qr("5077", [{"valueCoding": {"system": neuro_sys, "code": "77"}}])
    q_frei = befund_qr("5077", [{"valueCoding": {"system": neuro_sys, "code": "97"}}])
    g = [i for i in q_frei["item"] if i["linkId"] == L(5074)][0]
    g["item"].append({"linkId": L(5102), "answer": [{"valueString": "Sprachstörung links"}]})
    q_ohne_zeit = befund_qr("5077", [{"valueCoding": {"system": neuro_sys, "code": "01"}}])
    g = [i for i in q_ohne_zeit["item"] if i["linkId"] == L(5074)][0]
    g["item"] = [i for i in g["item"] if i["linkId"] != L(5095)]

    def diag_qr(codes, beginn=True):
        q = copy.deepcopy(sb2)
        d = [i for i in q["item"] if i["linkId"] == L(5130)][0]
        f = [i for i in d["item"] if i["linkId"] == L(5131)][0]
        f["answer"] = [{"valueCoding": {"system": "http://aktin.org/fhir/CodeSystem/aktin-cs-verdachtsdiagnosen", "code": c, "display": f"Diagnose {c}"}} for c in codes]
        if beginn:
            z = [i for i in q["item"] if i["linkId"] == L(5037)][0]
            z["item"] += [{"linkId": L(5040), "answer": [{"valueDateTime": "2024-01-16T17:50:00+01:00"}]},
                          {"linkId": L(5041), "answer": [{"valueCoding": {"system": SICH, "code": "02"}}]},
                          {"linkId": L(5039), "answer": [{"valueCoding": {"system": JN, "code": "01"}}]}]
        return q
    jobs = [(k, q) for k, _, q in plan]
    jobs += [("B-unbekannt", q_unbekannt), ("B-frei", q_frei), ("B-ohne-zeit", q_ohne_zeit),
             ("V-eine", diag_qr(["1808"])), ("V-zwei", diag_qr(["1808", "1301"])), ("V-drei", diag_qr(["1808", "1301", "1500"]))]
    q_leer = diag_qr(["1808"])
    d = [i for i in q_leer["item"] if i["linkId"] == L(5130)][0]; d["item"] = [i for i in d["item"] if i["linkId"] != L(5131)]
    jobs.append(("V-keine", q_leer))
    jobs.append(("V-ohne-beginn", diag_qr(["1808", "1301"], beginn=False)))
    with concurrent.futures.ThreadPoolExecutor(a.jobs) as ex:
        out = dict(ex.map(lambda j: (j[0], R.run(*j)), jobs))

    print("== Modul Befunde: je Feld alle Codes der ConceptMap")
    for key, nr, _ in plan:
        r = out[key]; grp, body, cmname, system, tsys, tver, reg, g1, son = cms[nr]
        codeconst, _, prof = gruppen[grp]
        check(f"{key} {grp}: exit 0, keine Fehler", r["rc"] == 0 and not [i for i in r["issues"] if i[1] == "error"], r["err"][:200] + str(r["issues"])[:200])
        obs = [o for o in resources(r["out"], "Observation") if "erstbefund" in kat(o) and o["code"]["coding"][0]["code"] == codeconst]
        erwartet = (len(reg) if body is None else 3) + (2 if g1 else 0)
        check(f"{key} {grp}: {erwartet} Observations (je Antwort eine)", len(obs) == erwartet, f"{len(obs)}")
        if len(obs) != erwartet:
            continue
        by = {}
        for o in obs:
            v = o.get("valueCodeableConcept")
            sp = None
            if v: sp = [c["code"] for c in v["coding"] if c["system"] == system]
            by[(sp[0] if sp else None) or ("D" + str(len(by)))] = o
        fehler = []
        for c, ziele in reg.items():
            if c not in by and body is None: fehler.append(f"{c}: keine Observation"); continue
            if c not in by: continue
            o = by[c]; cc = o["valueCodeableConcept"]["coding"]
            if "dataAbsentReason" in o: fehler.append(f"{c}: dataAbsentReason statt Wert")
            if ziele:
                t = ziele[0]
                hit = [x for x in cc if x["system"] == tsys and x["code"] == t["code"]]
                if not hit: fehler.append(f"{c}: Ziel {t['code']} fehlt")
                elif tver and hit[0].get("version") != tver: fehler.append(f"{c}: version {hit[0].get('version')} statt {tver}")
            elif len(cc) != 1: fehler.append(f"{c}: ohne Ziel, aber {len(cc)} Codings")
        check(f"{key} {grp}: {len(reg) if body is None else 3} regulaere Codes als Wert (Code der Spezifikation + Ziel der ConceptMap)", not fehler, "; ".join(fehler)[:300])
        ohne = [c for c, z in reg.items() if not z]
        if ohne: check(f"{key} {grp}: Codes ohne Ziel {ohne} nur mit Code der Spezifikation, kein Abbruch", all(len(by[c]["valueCodeableConcept"]["coding"]) == 1 for c in ohne if c in by))
        # Sonderwerte
        sd = [o for o in obs if "dataAbsentReason" in o]
        if g1:
            check(f"{key} {grp}: -1 und 99 als dataAbsentReason, ohne value[x]", len(sd) == 2 and all(not any(k.startswith("value") for k in o) for o in sd), str(len(sd)))
            zielcodes = {son[c][0]["code"] for c in SPECIAL if son.get(c)}
            got = {o["dataAbsentReason"]["coding"][0]["code"] for o in sd}
            check(f"{key} {grp}: dataAbsentReason = Ziel der zweiten Gruppe {sorted(zielcodes)}", got == zielcodes, str(got))
        else:
            check(f"{key} {grp}: keine zweite Gruppe in der ConceptMap, keine Sonderwerte, kein dataAbsentReason", not sd)
        # gemeinsamer Kopf
        probleme = []
        for o in obs:
            if o.get("status") != "final": probleme.append("status")
            if kat(o) != {"exam", "erstbefund"}: probleme.append("category")
            if not o.get("subject", {}).get("reference", "").startswith("urn:uuid:"): probleme.append("subject")
            if not o.get("encounter", {}).get("reference", "").startswith("urn:uuid:"): probleme.append("encounter")
            if "effectiveDateTime" not in o: probleme.append("effective")
            if not any(p.endswith(prof) for p in o.get("meta", {}).get("profile", [])): probleme.append("profile")
            if body and [c["code"] for c in o.get("bodySite", {}).get("coding", [])] != [body]: probleme.append("bodySite")
        check(f"{key} {grp}: Kopf (status final, category exam+erstbefund, subject, encounter, effective, Profil{', bodySite ' + body if body else ''})", not probleme, ", ".join(sorted(set(probleme))))

    ext = {nr: cms[nr] for nr in ("5103", "5104", "5105", "5106") if nr in cms}
    check("B-510x die vier Extremitaeten tragen vier verschiedene bodySite-Codes", len({v[1] for v in ext.values()}) == 4, str({k: v[1] for k, v in ext.items()}))

    print("\n== Sonderfaelle Befunde")
    r = out["B-unbekannt"]
    check("B-unbekannt Code 77 ohne Eintrag in der ConceptMap: exit 1, UNMAPPED, kein Ergebnis", r["rc"] == 1 and r["out"] is None and any(t == "UNMAPPED" for t, s, _ in r["issues"]), str(r["issues"])[:200])
    r = out["B-frei"]
    ob = [o for o in resources(r["out"], "Observation") if "erstbefund" in kat(o) and o["code"]["coding"][0]["code"] == "102957003"]
    frei = [o for o in ob if any(c["code"] == "74964007" for c in o.get("valueCodeableConcept", {}).get("coding", []))]
    check("B-frei Freitext 5102: eine Observation mit Code 74964007 und value.text", r["rc"] == 0 and len(frei) == 1 and frei[0]["valueCodeableConcept"].get("text") == "Sprachstörung links", str(len(frei)))
    check("B-frei Code 97 (ohne Ziel) neben dem Freitext: Wert nur mit Code der Spezifikation, kein Abbruch", len(ob) == 2 and any(len(o["valueCodeableConcept"]["coding"]) == 1 and o["valueCodeableConcept"]["coding"][0]["code"] == "97" for o in ob))
    r = out["B-ohne-zeit"]
    ob = [o for o in resources(r["out"], "Observation") if "erstbefund" in kat(o) and o["code"]["coding"][0]["code"] == "102957003"]
    check("B-ohne-zeit ohne Zeitpunkt 5095: effectiveDateTime = authored", r["rc"] == 0 and len(ob) == 1 and ob[0].get("effectiveDateTime") == mini["authored"], str(ob[0].get("effectiveDateTime") if ob else None))

    print("\n== Modul Verdachtsdiagnosen")
    for key, n in (("V-eine", 1), ("V-zwei", 2), ("V-drei", 3)):
        r = out[key]; cs = resources(r["out"], "Condition")
        check(f"{key} {n} Antwort(en): exit 0, {n} Condition(s), Abschnitt mit {n} Eintrag/Eintraegen", r["rc"] == 0 and len(cs) == n and
              [len(s["entry"]) for s in resources(r["out"], "Composition")[0]["section"] if s["title"] == "Verdachtsdiagnosen"] == [n], f"rc {r['rc']}, {len(cs)}")
        if len(cs) != n: continue
        mit = [c for c in cs if "onsetDateTime" in c or c.get("extension")]
        check(f"{key} Symptombeginn und beide Extensions nur an der ersten Condition", len(mit) == 1 and mit[0] is cs[0] and len(mit[0].get("extension", [])) == 2 and mit[0].get("onsetDateTime") == "2024-01-16T17:50:00+01:00", str([(c["code"]["coding"][0]["code"], c.get("onsetDateTime"), len(c.get("extension", []))) for c in cs]))
        urls = {e["url"].rsplit("-", 1)[-1] + ":" + e["valueCoding"]["code"] for e in cs[0].get("extension", [])}
        check(f"{key} Extensions: Sicherheit 02 (geschaetzt) und vor24h 01 (ja) mit dem Coding der Antwort", urls == {"sicherheit:02", "24h:01"}, str(urls))
        check(f"{key} Reihenfolge der Conditions folgt den Antworten", [c["code"]["coding"][0]["code"] for c in cs] == ["1808", "1301", "1500"][:n])
        fehl = [c["code"]["coding"][0]["code"] for c in cs if c.get("verificationStatus", {}).get("coding", [{}])[0].get("code") != "provisional" or "recordedDate" not in c or "subject" not in c or "encounter" not in c]
        check(f"{key} verificationStatus provisional, recordedDate, subject, encounter", not fehl, str(fehl))
    r = out["V-ohne-beginn"]; cs = resources(r["out"], "Condition")
    check("V-ohne-beginn ohne Felder 5040, 5041, 5039: zwei Conditions ohne onset und ohne Extension, keine Meldung", r["rc"] == 0 and len(cs) == 2 and
          all("onsetDateTime" not in c and not c.get("extension") for c in cs) and not [i for i in r["issues"] if i[1] != "information"], str(r["issues"])[:150])
    r = out["V-keine"]
    check("V-keine ohne Antwort zu 5131: keine Condition, kein Abschnitt Verdachtsdiagnosen", r["rc"] == 0 and not resources(r["out"], "Condition") and
          "Verdachtsdiagnosen" not in [s["title"] for s in resources(r["out"], "Composition")[0].get("section", [])])

    print(f"\nPASS {res['PASS']}, FAIL {res['FAIL']}")
    sys.exit(1 if res["FAIL"] else 0)


if __name__ == "__main__":
    main()
