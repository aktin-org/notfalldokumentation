// Bis Version 1.0.0: aktin-cs-future-loincs („Zukünftige LOINC Terme“). Mit 2.0.0 umbenannt, um die Codes der Präklinik ergänzt.
CodeSystem: AKTIN_CS_beobachtungen
Id: aktin-cs-beobachtungen
Title: "AKTIN-Codes für Beobachtungen ohne Standardcode (Code System)"
Description: "AKTIN-Codes für Beobachtungen, für die es keinen passenden Code in LOINC oder SNOMED CT gibt.\n\n**Regel**\n\nStandardcodes haben Vorrang. Ein Code steht nur in diesem Code System, solange für die Beobachtung kein Standardcode bestimmt ist. Wird später ein Standardcode bestimmt, tritt er im Profil als weiteres Coding neben den AKTIN-Code. Der AKTIN-Code bleibt für eine Übergangszeit gültig, damit die Zuordnung jederzeit eindeutig ist.\n\n**Herkunft**\n\nDas Code System hieß bis zur Version 1.0.0 des Leitfadens „Zukünftige LOINC Terme“ (aktin-cs-future-loincs) und in ART-DECOR zuletzt „Kandidaten LOINC Terme“ (aktin-cs-candidate-loincs). Die OID und alle bisherigen Codes sind unverändert. Anträge bei LOINC sind bisher nicht gestellt. Das Präfix FLN der älteren Codes stammt aus dieser Zeit und hat keine eigene Bedeutung mehr. Das Code System gilt für die Szenarien Notaufnahme und Präklinische Notfalldokumentation."
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablecodesystem"
* ^language = #de-DE
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2023-12-28T00:00:00+02:00"
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-beobachtungen"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.5.98"
* ^version = "2.0.0"
* ^status = #draft
* ^experimental = false
* ^publisher = "AKTIN e. V."
* ^contact[0].name = "AKTIN e. V."
* ^contact[0].telecom[0].system = #phone
* ^contact[0].telecom[0].value = "Tel. +49 391 67 28186"
* ^contact[0].telecom[1].system = #email
* ^contact[0].telecom[1].value = "office@aktin.org"
* ^caseSensitive = false
* ^content = #complete
* ^property[0].code = #status
* ^property[0].uri = "http://hl7.org/fhir/concept-properties#status"
* ^property[0].description = "A code that indicates the status of the concept. Values found in this version of the code system are: draft, deprecated"
* ^property[0].type = #code
* ^property[1].code = #effectiveDate
* ^property[1].uri = "http://hl7.org/fhir/concept-properties#effectiveDate"
* ^property[1].description = "The date at which the concept was status was last changed. This is calculated based on the highest of 'creation date', 'expiration date', and 'official release date'"
* ^property[1].type = #dateTime

* #FLN-11 "Ungeplante Vorstellung zum gleichen Vorstellungsgrund innerhalb von 28 Tagen" "Hat sich der Patient ungeplant zum gleichen Vorstellungsgrund (Leitsymptom) innerhalb von 28 Tagen wieder vorgestellt?"
* #FLN-11 ^property[0].code = #status
* #FLN-11 ^property[0].valueCode = #draft
* #FLN-11 ^property[1].code = #effectiveDate
* #FLN-11 ^property[1].valueDateTime = "2024-04-30"
* #FLN-12 "Zeit seit letzter Vorstellung zum gleichen Vorstellungsgrund" "Zeitabstand seit letzter Vorstellung zum gleichen Vorstellungsgrund (Leitsymptom) in Stunden oder Tagen"
* #FLN-12 ^property[0].code = #status
* #FLN-12 ^property[0].valueCode = #draft
* #FLN-12 ^property[1].code = #effectiveDate
* #FLN-12 ^property[1].valueDateTime = "2024-04-30"
* #FLN-13 "Direkter Arztkontakt" "Wurde keine Ersteinschätzung durchgeführt, da ein direkter Arztkontakt erfolgt ist?"
* #FLN-13 ^property[0].code = #status
* #FLN-13 ^property[0].valueCode = #draft
* #FLN-13 ^property[1].code = #effectiveDate
* #FLN-13 ^property[1].valueDateTime = "2024-04-30"
* #FLN-14 "Niedrigste GCS-Summe" "Die niedrigste GCS-Summe während der Dokumentation"
* #FLN-14 ^property[0].code = #status
* #FLN-14 ^property[0].valueCode = #draft
* #FLN-14 ^property[1].code = #effectiveDate
* #FLN-14 ^property[1].valueDateTime = "2024-04-30"
* #FLN-15 "Erste Schmerzmessung" "Das Ergebnis der ersten Schmerzmessung während der Dokumentation"
* #FLN-15 ^property[0].code = #status
* #FLN-15 ^property[0].valueCode = #draft
* #FLN-15 ^property[1].code = #effectiveDate
* #FLN-15 ^property[1].valueDateTime = "2024-04-30"
* #FLN-122 "CT-/MR-/DS-Angiographie" "Wurde und wenn wann wurde ein CT-/MR-/DS-Angiographie im Vergleich zur nativen Bildgebung durchgeführt worden?"
* #FLN-122 ^property[0].code = #status
* #FLN-122 ^property[0].valueCode = #draft
* #FLN-122 ^property[1].code = #effectiveDate
* #FLN-122 ^property[1].valueDateTime = "2024-04-30"
* #FLN-123 "Kombination Typen Verlegung und Entlassung" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Kombination der Typ Verlegung und Typ Entlassung für NoKeda"
* #FLN-123 ^property[0].code = #status
* #FLN-123 ^property[0].valueCode = #draft
* #FLN-123 ^property[1].code = #effectiveDate
* #FLN-123 ^property[1].valueDateTime = "2024-04-30"
* #FLN-124 "Zeitpunkt Entscheidung zur Verlegung / Entlassung" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Der Zeitpunkt, zu dem die Entscheidung zur stationären Verlegung oder ambulanten Entlassung festgelegt wurden. "
* #FLN-124 ^property[0].code = #status
* #FLN-124 ^property[0].valueCode = #draft
* #FLN-124 ^property[1].code = #effectiveDate
* #FLN-124 ^property[1].valueDateTime = "2024-04-30"
* #FLN-125 "Zeitpunkt Patient verlegungs- / entlassungsfähig" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Zeitpunkt, zu dem die Behandlung in der Notaufnahme beendet ist und die Befundung/Therapie/deren Dokumentation abgeschlossen wurde. Ab dann wartet der Patient auf ein Bett bzw. auf die Transportgelegenheit in die ambulante Versorgung, unter Umständen bei\n                        weiterer dokumentationswürdigem Monitoring und Therapie. "
* #FLN-125 ^property[0].code = #status
* #FLN-125 ^property[0].valueCode = #draft
* #FLN-125 ^property[1].code = #effectiveDate
* #FLN-125 ^property[1].valueDateTime = "2024-04-30"
* #FLN-126 "Zeitpunkt Patient verlegt / entlassen nach" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Wann wurde der Patient verlegt oder entlassen?"
* #FLN-126 ^property[0].code = #status
* #FLN-126 ^property[0].valueCode = #draft
* #FLN-126 ^property[1].code = #effectiveDate
* #FLN-126 ^property[1].valueDateTime = "2024-04-30"
* #FLN-127 "Stunde Beginn patientenbezogene Dokumentation" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Volle Stunde, zu der die patientenbezogene Dokumentation begonnen wurde"
* #FLN-127 ^property[0].code = #status
* #FLN-127 ^property[0].valueCode = #draft
* #FLN-127 ^property[1].code = #effectiveDate
* #FLN-127 ^property[1].valueDateTime = "2024-04-30"
* #FLN-128 "Datum Beginn patientenbezogene Dokumentation" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Datum des Beginns der patientenbezogenen Dokumentation"
* #FLN-128 ^property[0].code = #status
* #FLN-128 ^property[0].valueCode = #draft
* #FLN-128 ^property[1].code = #effectiveDate
* #FLN-128 ^property[1].valueDateTime = "2024-04-30"
* #FLN-129 "Zeit zwischen Ankunft und Aufnahme" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Zeit zwischen Ankunft des Patienten in dem Notfallzentrum und administrativer Aufnahme"
* #FLN-129 ^property[0].code = #status
* #FLN-129 ^property[0].valueCode = #draft
* #FLN-129 ^property[1].code = #effectiveDate
* #FLN-129 ^property[1].valueDateTime = "2024-04-30"
* #FLN-130 "Zeit zwischen Aufnahme und erster Ersteinschätzung" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Zeit zwischen Aufnahme und erster Ersteinschätzung"
* #FLN-130 ^property[0].code = #status
* #FLN-130 ^property[0].valueCode = #draft
* #FLN-130 ^property[1].code = #effectiveDate
* #FLN-130 ^property[1].valueDateTime = "2024-04-30"
* #FLN-131 "Zeit zwischen Aufnahme und erstem Arztkontakt" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Zeit zwischen Aufnahme und erstem Arztkontakt"
* #FLN-131 ^property[0].code = #status
* #FLN-131 ^property[0].valueCode = #draft
* #FLN-131 ^property[1].code = #effectiveDate
* #FLN-131 ^property[1].valueDateTime = "2024-04-30"
* #FLN-132 "Zeit zwischen Aufnahme und Verlegungs-/Entlassungsfähigkeit des Patienten" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Zeit zwischen Aufnahme und Verlegungs-/Entlassungsfähigkeit des Patienten"
* #FLN-132 ^property[0].code = #status
* #FLN-132 ^property[0].valueCode = #draft
* #FLN-132 ^property[1].code = #effectiveDate
* #FLN-132 ^property[1].valueDateTime = "2024-04-30"
* #FLN-133 "Zeit zwischen Aufnahme und Verlassen des Patienten" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Zeit zwischen Aufnahme und Verlassen des Patienten"
* #FLN-133 ^property[0].code = #status
* #FLN-133 ^property[0].valueCode = #draft
* #FLN-133 ^property[1].code = #effectiveDate
* #FLN-133 ^property[1].valueDateTime = "2024-04-30"
* #FLN-134 "Zeit bis zum Export" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Zeit [in vollen Stunden] vom Beginn der Vorstellung bis zum Export-Zeitpunkt aus dem Primärsystem; Bei mehr als 28 Tagen (=672 Stunden) Maximalwert angeben."
* #FLN-134 ^property[0].code = #status
* #FLN-134 ^property[0].valueCode = #draft
* #FLN-134 ^property[1].code = #effectiveDate
* #FLN-134 ^property[1].valueDateTime = "2024-04-30"
* #FLN-135 "Name des EDIS" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Name der lokal verwendeten Software zur primären Datenerfassung (EDIS, emergency department information system); wenn keine ED-Spezialanwendung verwendet wird, das KIS."
* #FLN-135 ^property[0].code = #status
* #FLN-135 ^property[0].valueCode = #draft
* #FLN-135 ^property[1].code = #effectiveDate
* #FLN-135 ^property[1].valueDateTime = "2024-04-30"
* #FLN-136 "Version des EDIS" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Versionsnummer und/oder Bezeichnung (nach Herstellerangaben) des EDIS (ggf. KIS)"
* #FLN-136 ^property[0].code = #status
* #FLN-136 ^property[0].valueCode = #draft
* #FLN-136 ^property[1].code = #effectiveDate
* #FLN-136 ^property[1].valueDateTime = "2024-04-30"
* #FLN-137 "Zeitpunkt Export aus EDIS" "Abgeleitete Informationen über Diagnostik zur Weitergabe - Zeitpunkt wann Datensatz aus dem EDIS an einen weiteren Datennutzer exportiert wurde"
* #FLN-137 ^property[0].code = #status
* #FLN-137 ^property[0].valueCode = #draft
* #FLN-137 ^property[1].code = #effectiveDate
* #FLN-137 ^property[1].valueDateTime = "2024-04-30"
* #FLN-138 "Auslandsreise innerhalb der letzten 12 Monate" "War der Patient innerhalb der letzten 12 Monate außerhalb Deutschlands"
* #FLN-138 ^property[0].code = #status
* #FLN-138 ^property[0].valueCode = #draft
* #FLN-138 ^property[1].code = #effectiveDate
* #FLN-138 ^property[1].valueDateTime = "2024-04-30"
// FLN-139 ist abgelöst: im ART-DECOR-Projekt nicht mehr geführt, in keinem Profil verwendet.
* #FLN-139 "Besuchte Länder" "Besuchte Länder in den letzten 12 Monaten"
* #FLN-139 ^property[0].code = #status
* #FLN-139 ^property[0].valueCode = #deprecated
* #FLN-139 ^property[1].code = #effectiveDate
* #FLN-139 ^property[1].valueDateTime = "2024-04-30"
* #FLN-140 "Fahrzeug des Verunfallten" "Welches Fahrzeug hat die verunfallte Person genutzt, oder war sie als Fußgängerin oder Fußgänger beteiligt"
* #FLN-140 ^property[0].code = #status
* #FLN-140 ^property[0].valueCode = #draft
* #FLN-140 ^property[1].code = #effectiveDate
* #FLN-140 ^property[1].valueDateTime = "2026-12-16"
* #schmerz-tolerabel "Schmerz tolerabel" "Subjektiver Bedarf nach einer Schmerztherapie: Schmerz tolerabel oder nicht tolerabel"
* #schmerz-tolerabel ^property[0].code = #status
* #schmerz-tolerabel ^property[0].valueCode = #draft
* #schmerz-tolerabel ^property[1].code = #effectiveDate
* #schmerz-tolerabel ^property[1].valueDateTime = "2026-12-14"
* #news2 "NEWS2-Score" "National Early Warning Score 2, Wertebereich 0 bis 20"
* #news2 ^property[0].code = #status
* #news2 ^property[0].valueCode = #draft
* #news2 ^property[1].code = #effectiveDate
* #news2 ^property[1].valueDateTime = "2026-12-14"
