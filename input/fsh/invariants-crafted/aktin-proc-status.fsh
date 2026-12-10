Invariant: aktin-proc-1
Description: "Bei status = completed MUSS ein Durchführungszeitpunkt angegeben sein."
Severity: #error
Expression: "status = 'completed' implies performed.hasValue()"

Invariant: aktin-proc-2
Description: "Bei status = not-done oder unknown MUSS performed[x] statt eines Wertes die Extension data-absent-reason tragen."
Severity: #error
Expression: "(status = 'not-done' or status = 'unknown') implies (performed.hasValue().not() and performed.extension('http://hl7.org/fhir/StructureDefinition/data-absent-reason').exists())"

Invariant: aktin-iso-1
Description: "Der Grund der Isolation MUSS angegeben sein, außer bei status = not-done oder unknown."
Severity: #error
Expression: "status = 'not-done' or status = 'unknown' or reasonCode.exists()"
