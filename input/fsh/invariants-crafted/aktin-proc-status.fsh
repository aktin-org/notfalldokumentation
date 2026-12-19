Invariant: aktin-proc-1
Description: "Bei status = completed MUSS ein Durchführungszeitpunkt angegeben sein."
Severity: #error
Expression: "status = 'completed' implies performed.hasValue()"

Invariant: aktin-iso-1
Description: "Der Grund der Isolation MUSS angegeben sein, außer bei status = not-done oder unknown."
Severity: #error
Expression: "status = 'not-done' or status = 'unknown' or reasonCode.exists()"

Invariant: aktin-iso-2
Description: "Bei status = not-done (keine Isolation) DARF kein Grund der Isolation angegeben sein, entsprechend negationInd=true ohne Begründung im CDA (NOTD-64)."
Severity: #error
Expression: "status = 'not-done' implies reasonCode.empty()"
