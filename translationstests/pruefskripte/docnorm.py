#!/usr/bin/env python3
"""Vergleich zweier Dokument-Bundles. Kennungen (id, fullUrl, Bundle-Kennung) bleiben ausser Betracht.
Verweise der Form urn:uuid:... werden strukturell verglichen: Typ der Zielressource und laufende Nummer."""
import json, re

def load(p): return json.load(open(p, encoding="utf-8"))

def _menge(x, keys=("coding", "category"), ohne_abschnittstext=True):
    """Listen der genannten Elemente als Mengen, Text der Abschnitte nicht vergleichen (IB-10).
    Immer als Menge gelesen wird 'category': die Kategorien der Befund-Profile sind offene Slices ohne Reihenfolge."""
    if isinstance(x, dict):
        o = {k: _menge(v, keys, ohne_abschnittstext) for k, v in x.items()}
        if ohne_abschnittstext and "section" in o and isinstance(o["section"], list):
            o["section"] = [{k: v for k, v in sec.items() if k != "text"} if isinstance(sec, dict) else sec for sec in o["section"]]
        for k in keys:
            if isinstance(o.get(k), list):
                o[k] = sorted(o[k], key=lambda v: json.dumps(v, sort_keys=True, ensure_ascii=False))
        return o
    if isinstance(x, list): return [_menge(v, keys, ohne_abschnittstext) for v in x]
    return x

def canon(b, lenient=False):
    b = _menge(b) if lenient else _menge(b, keys=("category",), ohne_abschnittstext=False)
    names, cnt = {}, {}
    for e in b.get("entry", []):
        t = e["resource"]["resourceType"]; cnt[t] = cnt.get(t, 0) + 1
        names[e.get("fullUrl")] = f"{t}#{cnt[t]}"
    def walk(x):
        if isinstance(x, dict): return {k: walk(v) for k, v in x.items() if k not in ("id", "fullUrl")}
        if isinstance(x, list): return [walk(v) for v in x]
        if isinstance(x, str):
            if x in names: return "->" + names[x]
            if re.fullmatch(r"urn:uuid:[0-9a-f-]{36}", x): return "->UNRESOLVED"
        return x
    c = walk(b); c.pop("identifier", None)
    return c

def flat(x, p=""):
    r = {}
    if isinstance(x, dict):
        for k, v in x.items(): r.update(flat(v, p + "/" + k))
    elif isinstance(x, list):
        for i, v in enumerate(x): r.update(flat(v, p + f"[{i}]"))
    else: r[p] = x
    return r

def diff(expected, actual, lenient=False):
    """Liste der Abweichungen; leer, wenn gleich. Mit lenient: Codings und Kategorien als Mengen, kein Abschnittstext."""
    fa, fb = flat(canon(expected, lenient)), flat(canon(actual, lenient))
    out = [f"{k}: nur erwartet ({fa[k]!r})" for k in fa if k not in fb]
    out += [f"{k}: nur Ergebnis ({fb[k]!r})" for k in fb if k not in fa]
    out += [f"{k}: {fa[k]} -> {fb[k]}" for k in fa if k in fb and fa[k] != fb[k]]
    return out


def same_resources(a, b):
    """Gleiche Ressourcen ohne Beruecksichtigung der Reihenfolge der Eintraege.
    In der Composition zaehlt je Abschnitt nur die Anzahl der Eintraege, denn die Verweise folgen der Reihenfolge."""
    def key(bundle):
        out = []
        for e in canon(bundle).get("entry", []):
            r = json.loads(json.dumps(e["resource"]))
            if r["resourceType"] == "Composition":
                for s in r.get("section", []): s["entry"] = len(s.get("entry", []))
            out.append(json.dumps(r, sort_keys=True, ensure_ascii=False))
        return sorted(out)
    return key(a) == key(b)
