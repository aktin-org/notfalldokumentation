# Beispiel: Kopf-CT nicht durchgeführt - AKTIN Notfalldokumentation v2.0.0

## Beispiel Procedure: Beispiel: Kopf-CT nicht durchgeführt

Profil: [CT Kopf durchgeführt (AKTIN)](StructureDefinition-aktin-pr-ct-kopf-durchgefuhrt.md)

**status**: Not Done

**category**: Imaging (procedure)

**code**: Computed tomography of head (procedure)

**subject**: Beispielpatientin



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
    "display" : "Beispielpatientin"
  }
}

```
