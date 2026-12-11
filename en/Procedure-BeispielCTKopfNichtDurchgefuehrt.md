# Beispiel: Kopf-CT nicht durchgeführt - AKTIN Notfalldokumentation v2.0.0

## Example Procedure: Beispiel: Kopf-CT nicht durchgeführt

Profile: [CT Kopf durchgeführt (AKTIN)](StructureDefinition-aktin-pr-ct-kopf-durchgefuhrt.md)

**status**: Not Done

**category**: Imaging (procedure)

**code**: Computed tomography of head (procedure)

**subject**: [Patient/BeispielPatient](https://simplifier.net/resolve?scope=de.ihe-d.terminology@3.0.1&canonical=http://fhir.de/packages/de.ihe-d.terminology/Patient/BeispielPatient)

**performed**: Absent because: not-applicable



## Resource Content

```json
{
  "resourceType" : "Procedure",
  "id" : "BeispielCTKopfNichtDurchgefuehrt",
  "meta" : {
    "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-kopf-durchgefuhrt"]
  },
  "status" : "not-done",
  "category" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "363679005",
      "display" : "Imaging (procedure)"
    }]
  },
  "code" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "303653007",
      "display" : "Computed tomography of head (procedure)"
    }]
  },
  "subject" : {
    "reference" : "Patient/BeispielPatient"
  },
  "_performedDateTime" : {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/data-absent-reason",
      "valueCode" : "not-applicable"
    }]
  }
}

```
