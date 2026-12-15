#!/usr/bin/env bash
# Validiert FHIR-Bundles mit dem HL7-Validator gegen output/package.tgz, ohne Terminologieserver (-tx n/a).
# Aufruf: bash validate_bundles.sh <validator_cli.jar> <fhir-home> <package.tgz> <ausgabeordner> <bundle.json>...
# <fhir-home> ist ein Ordner mit .fhir/packages (Inhalt von packages.zip). Er wird als user.home gesetzt, damit der Validator ohne Netz läuft.
# Ausgabe: je Datei eine Zeile mit der Zahl der Fehler und Warnungen; Exit 0 nur ohne Fehler, 1 bei Fehlern, 3 wenn der Validator nicht lief.
set -euo pipefail
if [ "$#" -lt 5 ]; then sed -n '2,6p' "$0"; exit 2; fi
JAR=$1; FHIR_HOME=$2; PKG=$3; OUT=$4; shift 4
mkdir -p "$OUT"
rm -f "$OUT/ergebnis.json"
if ! java -Xmx3g -Duser.home="$FHIR_HOME" -jar "$JAR" "$@" -version 4.0.1 -ig "$PKG" -tx n/a -output "$OUT/ergebnis.json" > "$OUT/validator.log" 2>&1; then
  tail -n 20 "$OUT/validator.log"; exit 3
fi
[ -s "$OUT/ergebnis.json" ] || { echo "Der Validator hat kein Ergebnis geschrieben, siehe $OUT/validator.log"; exit 3; }
python3 -I - "$OUT/ergebnis.json" "$@" <<'PY'
import json, sys
res = json.load(open(sys.argv[1], encoding="utf-8"))
dateien = sys.argv[2:]
entries = res["entry"] if res.get("resourceType") == "Bundle" else [{"resource": res}]
if len(entries) != len(dateien):
    print(f"Anzahl der Ergebnisse ({len(entries)}) passt nicht zu den Dateien ({len(dateien)})"); sys.exit(3)
msg = lambda i: (i.get("details") or {}).get("text") or i.get("diagnostics") or ""
fehler_gesamt = 0
for datei, e in zip(dateien, entries):
    iss = e["resource"].get("issue", [])
    err = [i for i in iss if i["severity"] in ("error", "fatal")]
    warn = [i for i in iss if i["severity"] == "warning"]
    fehler_gesamt += len(err)
    print(f"{datei}: {len(err)} Fehler, {len(warn)} Warnungen")
    for i in err[:10]:
        print("   FEHLER", (i.get("expression") or [""])[0][-80:], "|", msg(i)[:200])
sys.exit(1 if fehler_gesamt else 0)
PY
