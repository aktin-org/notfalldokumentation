Invariant: aktin-proc-1
Description: "Bei status = completed MUSS ein Durchführungszeitpunkt angegeben sein."
Severity: #error
Expression: "status = 'completed' implies performed.hasValue()"

Invariant: aktin-iso-1
Description: "Der Grund der Isolation MUSS angegeben sein, außer bei status = not-done oder unknown."
Severity: #error
Expression: "status = 'not-done' or status = 'unknown' or reasonCode.exists()"
