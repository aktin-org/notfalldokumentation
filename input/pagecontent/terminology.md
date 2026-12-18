Dies ist die Liste der bisherigen **Terminologien** für die AKTIN Akte „Notfalldokumentation“. Sie gehen auf die Terminologien der CDA-Leitfäden zurück. Wo dieser Leitfaden Codes auf SNOMED CT umstellt, behält der CDA-Leitfaden der Transitionsversion die bisherigen Codes in der bisherigen Version der Werteliste, siehe [Abgleich mit dem CDA-Leitfaden](emergencydepartment.html#cda-abgleich).

In der Arbeit des Technischen Komitees FHIR von HL7 Deutschland hat sich als Best Practice herausgestellt, Terminologien separat zu führen, zum Beispiel wegen unterschiedlicher Versionierungszyklen. Deshalb werden die zurzeit noch hier mit diesem Implementierungsleitfaden veröffentlichten Terminologien in Kürze in einen **eigenständigen Leitfaden** überführt und selbständig fortgeschrieben und konsentiert. Dies geschieht auch in Hinblick auf die gleichwertige Nutzung dieser Terminologien in den CDA-Leitfäden.

Für das Szenario [Präklinische Notfalldokumentation](scenarios.html#praeklinik) kommen die Wertelisten der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026, hinzu. Sie folgen demselben Namensschema wie die übrigen Terminologien (`aktin-vs-…` und `aktin-cs-…`) und sind an ihrer Beschreibung zu erkennen, die auf die Spezifikation verweist. Das Code System `aktin-cs-feldnamen` enthält die Kapitel- und Feldnamen des Datensatzes. Die Rechte an diesen Inhalten liegen bei der Sektion Notfalldokumentation der DIVI.

### Value Sets

<table style="border-collapse: collapse; width: 100%" border="1" >
<thead>
<tr style="text-align: left;">
<td><strong>Name</strong></td>
<td><strong>Beschreibung</strong></td>
</tr>
</thead>
<tbody>
{% for t_hash in site.data.resources -%}
{%- assign t = t_hash[1] %} 
{%- assign tp = t.path | split: "-" | first %} 
{% if tp == "ValueSet" %}
<tr>
  <td><a href="{{t.path}}">{{t.name}}</a></td>
  <td><strong>{{t.title}}</strong><p></p>{{t.description}}</td>
</tr>
{% endif %}
{% endfor %}
</tbody>
</table>

### Code Systems

<table style="border-collapse: collapse; width: 100%" border="1" >
<thead>
<tr style="text-align: left;">
<td><strong>Name</strong></td>
<td><strong>Beschreibung</strong></td>
</tr>
</thead>
<tbody>
{% for t_hash in site.data.resources -%}
{%- assign t = t_hash[1] %} 
{%- assign tp = t.path | split: "-" | first %} 
{% if tp == "CodeSystem" %}
<tr>
  <td><a href="{{t.path}}">{{t.name}}</a></td>
  <td><strong>{{t.title}}</strong><p></p>{{t.description}}</td>
</tr>
{% endif %}
{% endfor %}
</tbody>
</table>

### Concept Maps

<table style="border-collapse: collapse; width: 100%" border="1" >
<thead>
<tr style="text-align: left;">
<td><strong>Name</strong></td>
<td><strong>Beschreibung</strong></td>
</tr>
</thead>
<tbody>
{% for t_hash in site.data.resources -%}
{%- assign t = t_hash[1] %} 
{%- assign tp = t.path | split: "-" | first %} 
{% if tp == "ConceptMap" %}
<tr>
  <td><a href="{{t.path}}">{{t.name}}</a></td>
  <td><strong>{{t.title}}</strong><p></p>{{t.description}}</td>
</tr>
{% endif %}
{% endfor %}
</tbody>
</table>

### Naming Systems

{% include list-simple-namingsystems.xhtml %}

<p> <p/>