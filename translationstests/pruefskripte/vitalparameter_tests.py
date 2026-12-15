import json,copy,subprocess,os,sys,collections,argparse,tempfile
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from linkids import lid
"""Tests des Moduls aktin-sm-prae-vitalparameter (Welle 1, erste Haelfte) ueber das Hauptskript.
Aufruf: python3 vitalparameter_tests.py --base <translationstests> --maps <input/maps> --conceptmaps <Ordner> --jar <fml-runtime.jar>"""
ap=argparse.ArgumentParser(); ap.add_argument("--base",required=True); ap.add_argument("--maps",required=True)
ap.add_argument("--conceptmaps",required=True); ap.add_argument("--jar",required=True); ap.add_argument("--work",default="")
ap.add_argument("--eintraege",type=int,default=11,help="Eintraege des Abschnitts Vitalparameter bei Storyboard 2: 11 ohne, 16 mit der zweiten Haelfte der Welle 1")
A=ap.parse_args()
W=A.work or tempfile.mkdtemp(prefix="vital-"); os.makedirs(W,exist_ok=True)
JAR=A.jar
MAIN="http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung"
src=json.load(open(A.base+"/aktin-sm-prae-episodenzusammenfassung/input/QuestionnaireResponse-storyboard2.json",encoding="utf-8"))
exp=json.load(open(A.base+"/aktin-sm-prae-episodenzusammenfassung/expected/Bundle-storyboard2.json",encoding="utf-8"))
maps=A.maps; cms=A.conceptmaps
def run(key,qr,extra=()):
    p=f"{W}/{key}.qr.json"; json.dump(qr,open(p,"w"),ensure_ascii=False)
    o=f"{W}/{key}.out.json"; r=f"{W}/{key}.rep.json"
    for f in (o,r):
        if os.path.exists(f): os.remove(f)
    cp=subprocess.run(["java","-jar",JAR,"transform","--map",MAIN,"--source",p,"--resources",maps,"--resources",cms,"--out",o,"--report",r,*extra],capture_output=True,text=True)
    iss=[(i["severity"],(i.get("details") or {}).get("text"),i.get("diagnostics","")[:140]) for i in json.load(open(r)).get("issue",[])] if os.path.exists(r) else []
    b=json.load(open(o)) if os.path.exists(o) else None
    err="\n".join(l for l in cp.stderr.splitlines() if not l.startswith("Picked up"))
    return cp.returncode,b,iss,err
def grp(q,n): return [i for i in q["item"] if i["linkId"]==lid(n)][0]
def fld(q,g,n): return [i for i in grp(q,g)["item"] if i["linkId"]==lid(n)][0]
def vitals(b): return [e["resource"] for e in b["entry"] if e["resource"]["resourceType"]=="Observation" and "vitalsigns" in e["resource"]["meta"]["profile"][0]]
def prof(r): return r["meta"]["profile"][0].rsplit("-",1)[-1]
def kat(r): return [c["code"] for k in r["category"] for c in k["coding"] if "befundzeitpunkt" in c["system"]][0]
def find(b,p,k):
    x=[r for r in vitals(b) if r["meta"]["profile"][0].endswith(p) and kat(r)==k]; return x[0] if x else None
def setq(q,g,n,v,code=None):
    a=fld(q,g,n)["answer"][0]
    if "valueQuantity" in a: a["valueQuantity"]["value"]=v
    else: a["valueInteger"]=v
res=collections.Counter()
def check(name,cond,detail=""):
    res["PASS" if cond else "FAIL"]+=1; print(("PASS " if cond else "FAIL ")+name+("" if cond else "  ("+str(detail)[:300]+")"))
# V-01 Storyboard 2 unveraendert
rc,b,iss,err=run("V-01",src)
check("V-01 Storyboard 2: Lauf ohne Meldung",rc==0 and not [i for i in iss if i[0] in("error","warning")],err[:200]+str(iss))
v=vitals(b) if b else []
check("V-01 elf Vitalparameter (6 Erstbefund, 5 Abschlussbefund)",len(v)==11 and sum(kat(r)=="erstbefund" for r in v)==6,len(v))
sec=[s["title"] for s in b["entry"][0]["resource"]["section"]]
check("V-01 Abschnitte: Vitalparameter und Scores, Befunde, Verdachtsdiagnosen, Medikation",sec==["Vitalparameter und Scores","Befunde","Verdachtsdiagnosen","Medikation"],sec)
check(f"V-01 Abschnitt Vitalparameter fuehrt {A.eintraege} Eintraege",len(b["entry"][0]["resource"]["section"][0]["entry"])==A.eintraege,len(b["entry"][0]["resource"]["section"][0]["entry"]))
urls={e["fullUrl"] for e in b["entry"]}; refs=[x["reference"] for s in b["entry"][0]["resource"]["section"] for x in s.get("entry",[])]
check("V-01 alle Verweise der Abschnitte loesen auf",all(r in urls for r in refs))
# Vergleich mit dem erwarteten Bundle (je Profil und Befundzeitpunkt)
def flat(o,pre="",out=None):
    out={} if out is None else out
    if isinstance(o,dict):
        for k,x in o.items():
            if k in("id","subject","encounter"): continue
            flat(x,pre+"/"+k,out)
    elif isinstance(o,list):
        for i,x in enumerate(o): flat(x,pre+f"[{i}]",out)
    else: out[pre]=o
    return out
ex=[e["resource"] for e in exp["entry"] if e["resource"]["resourceType"]=="Observation"]
def exfind(p,k):
    x=[r for r in ex if r["meta"]["profile"][0].endswith(p) and kat(r)==k]; return x[0] if x else None
for p in ("herzfrequenz","atemfrequenz","sattigung","korperkerntemperatur","blutdruck","coma-scale"):
    for k in ("erstbefund","abschlussbefund"):
        a=find(b,p,k); e=exfind(p,k)
        if a is None and e is None: continue
        if a is None or e is None: check(f"V-01 {p} {k}: Ressource in beiden",False,f"Ergebnis {a is not None}, erwartet {e is not None}"); continue
        fa,fe=flat(a),flat(e)
        only_a=sorted(set(fa)-set(fe)); only_e=sorted(set(fe)-set(fa)); diff=sorted(x for x in fa if x in fe and fa[x]!=fe[x])
        print(f"BEFUND {p} {k}: nur Ergebnis {len(only_a)}, nur erwartet {len(only_e)}, anders {len(diff)}  {only_a[:3]} | {only_e[:3]} | {[ (d,fa[d],fe[d]) for d in diff[:2]]}")
        # Wert und Zeitpunkt muessen stimmen
        vk=[x for x in fe if "/valueQuantity/value" in x or x.startswith("/effective")]
        check(f"V-01 {p} {k}: Wert und Zeitpunkt wie erwartet",all(fa.get(x)==fe[x] for x in vk),[(x,fa.get(x),fe[x]) for x in vk if fa.get(x)!=fe[x]][:2])
# Sonderwerte
def variant(key,edits):
    q=copy.deepcopy(src); 
    for e in edits: e(q)
    return run(key,q)
def dar(r): return (r.get("dataAbsentReason") or {}).get("coding",[{}])[0].get("code")
specs=[("HF -1","herzfrequenz",5074,5080,-1,"not-performed"),("HF 999","herzfrequenz",5074,5080,999,"unknown"),
       ("AF 99","atemfrequenz",5074,5081,99,"unknown"),("AF -1","atemfrequenz",5074,5081,-1,"not-performed"),
       ("SpO2 999","sattigung",5074,5082,999,"unknown"),("Temp 99.9","korperkerntemperatur",5074,5088,99.9,"unknown"),("Temp -1.0","korperkerntemperatur",5074,5088,-1.0,"not-performed"),
       ("GCS -1","coma-scale",5074,5076,-1,"not-performed"),("GCS 99","coma-scale",5074,5076,99,"unknown"),("HF 999 Abschluss","herzfrequenz",5206,5212,999,"unknown")]
for nm,p,g,n,val,code in specs:
    rc,bb,iss,err=variant("S-"+nm.replace(" ","_"),[lambda q,g=g,n=n,val=val: setq(q,g,n,val)])
    k="erstbefund" if g==5074 else "abschlussbefund"
    r=find(bb,p,k) if bb else None
    ok=rc==0 and r is not None and dar(r)==code and not any(x.startswith("value") for x in r)
    check(f"S {nm}: dataAbsentReason {code}, kein Wert",ok,(rc,err[:150],dar(r) if r else None,[x for x in (r or {}) if x.startswith("value")]))
    others=[x for x in vitals(bb)] if bb else []
    check(f"S {nm}: die uebrigen Werte bleiben",len(others)==11)
# Blutdruck Sonderwerte
rc,bb,iss,err=variant("S-BP",[lambda q: setq(q,5074,5078,-1), lambda q: setq(q,5074,5111,999)])
r=find(bb,"blutdruck","erstbefund") if bb else None
comps=[(c["code"]["coding"][0]["code"],(c.get("dataAbsentReason") or {}).get("coding",[{}])[0].get("code"),"valueQuantity" in c) for c in (r or {}).get("component",[])]
check("S BP systolisch -1, diastolisch 999: zwei Komponenten mit dataAbsentReason, ohne Wert",rc==0 and comps==[("8480-6","not-performed",False),("8462-4","unknown",False)],(rc,err[:150],comps))
# nur systolisch
def rm(q,g,n): grp(q,g)["item"]=[i for i in grp(q,g)["item"] if i["linkId"]!=lid(n)]
rc,bb,iss,err=variant("S-BPsys",[lambda q: rm(q,5074,5111)])
r=find(bb,"blutdruck","erstbefund") if bb else None
check("S BP nur systolisch: Observation mit einer Komponente",rc==0 and r is not None and len(r["component"])==1 and r["component"][0]["code"]["coding"][0]["code"]=="8480-6",(rc,err[:150]))
# ohne Zeitpunkt: authored
rc,bb,iss,err=variant("T-ohne-Zeit",[lambda q: rm(q,5074,5095)])
ef=[r.get("effectiveDateTime") for r in (vitals(bb) if bb else []) if kat(r)=="erstbefund"]
check("T ohne Zeitpunkt 5095: alle Vitalparameter des Erstbefunds tragen authored",rc==0 and ef and set(ef)=={src["authored"]},(rc,err[:150],set(ef)))
eab=[r.get("effectiveDateTime") for r in (vitals(bb) if bb else []) if kat(r)=="abschlussbefund"]
check("T ohne Zeitpunkt 5095: der Abschlussbefund behaelt 5222",set(eab)=={"2024-01-16T19:16:00+01:00"},set(eab))
# ohne Vitalparameter
def rmall(q):
    for g in (5074,5206):
        for n in (5076,5078,5080,5081,5082,5084,5088,5111,5208,5210,5212,5213,5214,5215,5234,
                  5083,5085,5086,5087,5094,5112,5114,5115,5235):   # zweite Haelfte der Welle 1
            rm(q,g,n)
    q["item"]=[i for i in q["item"] if i["linkId"] not in (lid(5051),lid(5241))]   # Alter und letzter Blutzucker
rc,bb,iss,err=variant("T-ohne-Vitalwerte",[rmall])
check("T ohne Vitalwerte: kein Abschnitt Vitalparameter, Befunde bleiben",rc==0 and "Vitalparameter und Scores" not in [s["title"] for s in bb["entry"][0]["resource"].get("section",[])],err[:200])
# Schmerz
def addpain(q):
    fld(q,5074,5080)  # Existenz
    grp(q,5074)["item"].append({"linkId":lid(5084),"text":"Schmerz","answer":[{"valueInteger":7}]})
rc,bb,iss,err=variant("T-Schmerz",[addpain])
r=find(bb,"schmerz","erstbefund") if bb else None
check("T Schmerz 7: Observation mit valueQuantity 7, code {score}",rc==0 and r is not None and r["valueQuantity"]["value"]==7 and r["valueQuantity"]["code"]=="{score}" and [c["code"] for c in r["code"]["coding"]]==["225908003","72514-3"],(rc,err[:200],r))
def addpain2(q): grp(q,5074)["item"].append({"linkId":lid(5084),"text":"Schmerz","answer":[{"valueInteger":-1}]})
rc,bb,iss,err=variant("S-Schmerz-1",[addpain2]); r=find(bb,"schmerz","erstbefund") if bb else None
check("S Schmerz -1: dataAbsentReason not-performed",rc==0 and r is not None and dar(r)=="not-performed" and "valueQuantity" not in r,(rc,err[:150]))
# Wiederholungen
def twice(q): fld(q,5074,5080)["answer"].append({"valueQuantity":{"value":118,"unit":"/min","system":"http://unitsofmeasure.org","code":"/min"}})
rc,bb,iss,err=variant("T-HF-zweimal",[twice])
check("T zwei Antworten auf 5080: zwei Observations",rc==0 and sum(1 for r in vitals(bb) if prof(r)=="herzfrequenz" and kat(r)=="erstbefund")==2,(rc,err[:150]))
print("\nPASS",res["PASS"],"FAIL",res["FAIL"])
