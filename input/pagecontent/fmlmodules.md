### FHIR Mapping Language Module

Diese Seite führt die Module in der FHIR Mapping Language (FML) auf, die zu diesem Leitfaden gehören. Ein Modul ist eine StructureMap. Es überführt die Antworten eines erfassten Fragebogens in Ressourcen der AKTIN Akte „Notfalldokumentation“. Das Verfahren beschreibt der Abschnitt [Transformation mit der FHIR Mapping Language](technicalbackground.html#fml).

#### Module

<table style="border-collapse: collapse; width: 100%" border="1" >
<thead>
<tr style="text-align: left;">
<td><strong>Modul</strong></td>
<td><strong>Beschreibung</strong></td>
<td><strong>Skript</strong></td>
<td><strong>Version</strong></td>
</tr>
</thead>
<tbody>
{% for r_hash in site.data.resources -%}
{%- assign key = r_hash[0] -%}
{%- assign r = r_hash[1] -%}
{%- if key contains "StructureMap/" -%}
<tr>
  <td><a href="{{r.path}}">{{r.name}}</a></td>
  <td>{{r.description}}</td>
  <td><code>{{r.source}}</code></td>
  <td>{{r.version}}</td>
</tr>
{%- endif -%}
{%- endfor -%}
</tbody>
</table>

Die Tabelle wird beim Erzeugen des Leitfadens aus den vorhandenen StructureMaps gefüllt. Der Link in der Spalte Modul führt auf die Seite der StructureMap mit dem FML-Skript. Die Beschreibung stammt aus der ersten Kommentarzeile des Skripts. Quelle, Zielprofile und ConceptMaps eines Moduls stehen im Kommentar vor der ersten Gruppe des Skripts.

#### Aufbau eines Moduls

Jedes Modul liegt als FML-Skript im Ordner `input/maps` des Repositories. Der IG Publisher erzeugt daraus die StructureMap und zeigt auf ihrer Seite das Skript und die Ressource in JSON und XML.

* Der Name des Skripts, der Name der StructureMap und der letzte Teil ihrer Adresse sind gleich und beginnen mit `aktin-sm-`.
* Die erste Kommentarzeile nach der Kopfzeile ist die Beschreibung des Moduls. Sie erscheint in der Tabelle oben.
* Ein Modul behandelt einen fachlichen Bereich, zum Beispiel die Medikation. Es erzeugt ein Bundle mit je einer Ressource pro dokumentierter Angabe.
* Der Code der Spezifikation bleibt in der Ressource als Coding erhalten. ConceptMaps ergänzen die Codes der Standardterminologien.
* Die Zielprofile stehen in `meta.profile` der erzeugten Ressourcen. Gegen sie wird das Ergebnis validiert.

#### Geplante Module

Die weiteren Module folgen den [Prioritäten der klinisch relevanten Elemente](prehospital.html). Für die Priorität 1 sind neben der Medikation Module für die Erst- und Abschlussbefunde, die Vitalparameter, die Verdachtsdiagnosen und die Angaben zur Person vorgesehen. Die Zielprofile und die ConceptMaps dafür liegen als Entwurf vor.
