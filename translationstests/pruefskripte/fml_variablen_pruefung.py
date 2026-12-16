#!/usr/bin/env python3
"""Sucht in FML-Skripten nach where-Bedingungen, in denen ein Name als Elementname gelesen wird, obwohl eine Variable
gleichen Namens im umschliessenden Block sichtbar ist.
Die HAPI-Engine loest einen Namen am Anfang eines FHIRPath-Ausdrucks zuerst als Variable auf. Steht im umschliessenden
Block 'komponente.code as code', dann vergleicht 'where (code != "-1")' in einem inneren Block die Variable und nicht das
Kind 'code' des Quellelements. Variablen aus Geschwisterregeln sind nicht sichtbar und gelten nicht als Treffer.
Aufruf: python3 fml_variablen_pruefung.py <Ordner mit .map> ...   Exit 1, wenn ein Treffer vorliegt."""
import os, re, sys

RESERVIERT = {"and", "or", "not", "true", "false", "iif", "where", "exists", "empty", "xor", "implies", "is", "as"}

def ohne_text(z):
    z = re.sub(r"'[^']*'", "''", z)
    z = re.sub(r'"[^"]*"', '""', z)
    return re.sub(r"//.*", "", z)

def bedingungen(z):
    """Inhalt jeder where-Klammer der Regelzeile, mit ausgeglichenen Klammern."""
    out = []
    for m in re.finditer(r"\bwhere\s*\(", z):
        i, tiefe = m.end(), 1
        while i < len(z) and tiefe:
            tiefe += (z[i] == "(") - (z[i] == ")")
            i += 1
        out.append(z[m.end():i - 1])
    return out

def treffer(pfad):
    out, stack = [], []
    gruppe = None
    for nr, roh in enumerate(open(pfad, encoding="utf-8").read().splitlines(), 1):
        z = ohne_text(roh)
        if not z.strip(): continue
        m = re.match(r"\s*group\s+(\w+)\s*\((.*?)\)", z)
        if m:
            gruppe = m.group(1)
            stack = [set(re.findall(r"(?:source|target)\s+(\w+)", m.group(2)))]
            continue
        if gruppe is None: continue
        sichtbar = set().union(*stack) if stack else set()
        for cond0 in bedingungen(z):
            cond = re.sub(r"%\w+", "", cond0)
            for name in set(re.findall(r"(?<![\w.%$])([A-Za-z_]\w*)(?!\s*[\w(])", cond)):
                if name not in RESERVIERT and name in sichtbar:
                    out.append((nr, gruppe, name, roh.strip()[:150]))
        deklariert = set(re.findall(r"\bas\s+(\w+)", z))
        opens, closes = z.count("{"), z.count("}")
        for _ in range(closes): 
            if stack: stack.pop()
        if opens:
            stack.append(deklariert)
            for _ in range(opens - 1): stack.append(set())
    return out

def main():
    gefunden = 0
    for ordner in sys.argv[1:]:
        for fn in sorted(os.listdir(ordner)):
            if not fn.endswith(".map"): continue
            for nr, g, name, z in treffer(os.path.join(ordner, fn)):
                gefunden += 1
                print(f"TREFFER {fn}:{nr} Gruppe {g}: '{name}' ist im umschliessenden Block eine Variable und ueberdeckt das Kind gleichen Namens   [{z}]")
    print(f"{gefunden} Treffer")
    sys.exit(1 if gefunden else 0)

main()
