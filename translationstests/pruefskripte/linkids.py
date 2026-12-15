"""Feldnummer zu linkId. Die linkId der QuestionnaireResponse ist der Feldname der Spezifikation (seit I-005a), die Nummer steht
in translationstests/linkid-feldnamen.json. Eine unbekannte Nummer ist ein Fehler, damit kein Test ins Leere laeuft.
Gesucht wird die Datei neben dem Skript, im Elternordner und unter --base (fuer die Kopie in fml3t/tests/aktin-minimal)."""
import json, os, sys

_HIER = os.path.dirname(os.path.abspath(__file__))
_KANDIDATEN = [os.path.join(_HIER, "..", "linkid-feldnamen.json"), os.path.join(_HIER, "linkid-feldnamen.json")]
for _i, _a in enumerate(sys.argv):
    if _a == "--base" and _i + 1 < len(sys.argv):
        _KANDIDATEN.append(os.path.join(sys.argv[_i + 1], "linkid-feldnamen.json"))
    elif _a.startswith("--base="):
        _KANDIDATEN.append(os.path.join(_a.split("=", 1)[1], "linkid-feldnamen.json"))
_PFAD = next((p for p in _KANDIDATEN if os.path.isfile(p)), None)
if _PFAD is None:
    raise SystemExit("linkid-feldnamen.json nicht gefunden, gesucht in: " + ", ".join(os.path.normpath(p) for p in _KANDIDATEN))
with open(_PFAD, encoding="utf-8") as _f:
    NAMEN = json.load(_f)

def lid(nummer):
    return NAMEN[str(nummer)]
