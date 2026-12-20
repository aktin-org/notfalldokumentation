// Aus input/resources/aktin-cs-snomed-postcoordinations.json nach FSH übertragen
CodeSystem: Snomed_postcoordinations
Id: aktin-cs-snomed-postcoordinations
Title: "SNOMED-CT Postkoordinierte Terme (Code System)"
Description: "Dieses Codessystem umfasst SNOMED-CT Postkoordinierte Terme zur Nutzung in der Notfalldokumentation.\n\n**Hintergrund**\n\nIn der Notfalldokumentation werden SNOMED-CT Postkoordinierte Terme verwendet, was an sich kein problem darstellt, wenn diese als \"String-Konstanten\" in Value Sets oder                     Terminologieassoziationen aufgefasst werden. Allerdings sind die meisten dieser Begriffe Kandidaten, um in SNOMED International als präkoordinierte aufgenommen zu werden. Um eine sofortige Nutzung von SNOMED-CT Postkoordinierten Terme zu gewährleisten und sie dennoch zu einem späteren Zeitpunkt nach der Einführung der präkoordinierten Termen übergangsmäßig zugleich zu verwenden                     und eine Eindeutige Zuordnung zu allen Zeiten zu erlauben, werden die meisten SNOMED-CT Postkoordinierte Terme zur Nutzung in der Notfalldokumentation hier mit einem \"Notfall\"-Code versehen.\n\nDie Ersatz-Terme sind zusammengesetzt aus \"SCT-POCC\" für SNOMED-CT Postkoordiniertes Konzept, einem Bindestrich und dem Fokuskonzept oder Differenzierungskonzept aus dem SNOMED-CT                     Ausdruck."
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablecodesystem"
* ^language = #de-DE
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2023-12-30T00:00:00+02:00"
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.5.99"
* ^version = "2023-12-30T00:00:00"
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
* ^property[0].description = "A code that indicates the status of the concept. Values found in this version of the code system are: draft"
* ^property[0].type = #code
* ^property[1].code = #effectiveDate
* ^property[1].uri = "http://hl7.org/fhir/concept-properties#effectiveDate"
* ^property[1].description = "The date at which the concept was status was last changed. This is calculated based on the highest of 'creation date', 'expiration date', and 'official release date'"
* ^property[1].type = #dateTime

* #SCTPOCC-44301001 "Verdacht auf Suizid" "413350009:246090004=44301001,408729009=415684004 |Finding with explicit context|:|Associated finding|=|Suicide|,|Finding context|=|Suspected|"
* #SCTPOCC-44301001 ^designation[0].language = #en-US
* #SCTPOCC-44301001 ^designation[0].use.system = "http://snomed.info/sct"
* #SCTPOCC-44301001 ^designation[0].use.code = #900000000000013009
* #SCTPOCC-44301001 ^designation[0].use.display = "Synonym"
* #SCTPOCC-44301001 ^designation[0].value = "Suspected suicide"
* #SCTPOCC-44301001 ^property[0].code = #status
* #SCTPOCC-44301001 ^property[0].valueCode = #draft
* #SCTPOCC-44301001 ^property[1].code = #effectiveDate
* #SCTPOCC-44301001 ^property[1].valueDateTime = "2023-12-30"
* #SCTPOCC-52684005 "Verdacht auf Gewaltverbrechen" "413350009:246090004=52684005,408729009=415684004 |Finding with explicit context|:|Associated finding|=|Assault|,|Finding context|=|Suspected|"
* #SCTPOCC-52684005 ^designation[0].language = #en-US
* #SCTPOCC-52684005 ^designation[0].use.system = "http://snomed.info/sct"
* #SCTPOCC-52684005 ^designation[0].use.code = #900000000000013009
* #SCTPOCC-52684005 ^designation[0].use.display = "Synonym"
* #SCTPOCC-52684005 ^designation[0].value = "Suspected assault"
* #SCTPOCC-52684005 ^property[0].code = #status
* #SCTPOCC-52684005 ^property[0].valueCode = #draft
* #SCTPOCC-52684005 ^property[1].code = #effectiveDate
* #SCTPOCC-52684005 ^property[1].valueDateTime = "2023-12-30"
* #SCTPOCC-49499008 "MTS-Indikatoren ROT" "713011005:363702006=225334002,260870009=49499008 |Assessment using Manchester Triage System|:|Has focus|=|Intervention regime|,|Priority|=|Stat|"
* #SCTPOCC-49499008 ^designation[0].language = #en-US
* #SCTPOCC-49499008 ^designation[0].use.system = "http://snomed.info/sct"
* #SCTPOCC-49499008 ^designation[0].use.code = #900000000000013009
* #SCTPOCC-49499008 ^designation[0].use.display = "Synonym"
* #SCTPOCC-49499008 ^designation[0].value = "MTS Indicators RED"
* #SCTPOCC-49499008 ^property[0].code = #status
* #SCTPOCC-49499008 ^property[0].valueCode = #draft
* #SCTPOCC-49499008 ^property[1].code = #effectiveDate
* #SCTPOCC-49499008 ^property[1].valueDateTime = "2023-12-30"
* #SCTPOCC-25876001 "MTS-Indikatoren ORANGE" "713011005:363702006=225334002,260870009=25876001 |Assessment using Manchester Triage System|:|Has focus|=|Intervention regime|,|Priority|=|Emergency|"
* #SCTPOCC-25876001 ^designation[0].language = #en-US
* #SCTPOCC-25876001 ^designation[0].use.system = "http://snomed.info/sct"
* #SCTPOCC-25876001 ^designation[0].use.code = #900000000000013009
* #SCTPOCC-25876001 ^designation[0].use.display = "Synonym"
* #SCTPOCC-25876001 ^designation[0].value = "MTS Indicators ORANGE"
* #SCTPOCC-25876001 ^property[0].code = #status
* #SCTPOCC-25876001 ^property[0].valueCode = #draft
* #SCTPOCC-25876001 ^property[1].code = #effectiveDate
* #SCTPOCC-25876001 ^property[1].valueDateTime = "2023-12-30"
* #SCTPOCC-103391001 "MTS-Indikatoren GELB" "713011005:363702006=225334002,260870009=103391001 |Assessment using Manchester Triage System|:|Has focus|=|Intervention regime|,|Priority|=|Urgency|"
* #SCTPOCC-103391001 ^designation[0].language = #en-US
* #SCTPOCC-103391001 ^designation[0].use.system = "http://snomed.info/sct"
* #SCTPOCC-103391001 ^designation[0].use.code = #900000000000013009
* #SCTPOCC-103391001 ^designation[0].use.display = "Synonym"
* #SCTPOCC-103391001 ^designation[0].value = "MTS Indicators YELLOW"
* #SCTPOCC-103391001 ^property[0].code = #status
* #SCTPOCC-103391001 ^property[0].valueCode = #draft
* #SCTPOCC-103391001 ^property[1].code = #effectiveDate
* #SCTPOCC-103391001 ^property[1].valueDateTime = "2023-12-30"
* #SCTPOCC-394848005 "MTS-Indikatoren GRÜN" "713011005:363702006=225334002,260870009=394848005 |Assessment using Manchester Triage System|:|Has focus|=|Intervention regime|,|Priority|=|Normal priority|"
* #SCTPOCC-394848005 ^designation[0].language = #en-US
* #SCTPOCC-394848005 ^designation[0].use.system = "http://snomed.info/sct"
* #SCTPOCC-394848005 ^designation[0].use.code = #900000000000013009
* #SCTPOCC-394848005 ^designation[0].use.display = "Synonym"
* #SCTPOCC-394848005 ^designation[0].value = "MTS Indicators GREEN"
* #SCTPOCC-394848005 ^property[0].code = #status
* #SCTPOCC-394848005 ^property[0].valueCode = #draft
* #SCTPOCC-394848005 ^property[1].code = #effectiveDate
* #SCTPOCC-394848005 ^property[1].valueDateTime = "2023-12-30"
* #SCTPOCC-1269489004 "MTS-Präsentationsdiagramm" "713011005:116680003=1269489004 |Assessment using Manchester Triage System|:|Is a|=|Chief complaint|"
* #SCTPOCC-1269489004 ^designation[0].language = #en-US
* #SCTPOCC-1269489004 ^designation[0].use.system = "http://snomed.info/sct"
* #SCTPOCC-1269489004 ^designation[0].use.code = #900000000000013009
* #SCTPOCC-1269489004 ^designation[0].use.display = "Synonym"
* #SCTPOCC-1269489004 ^designation[0].value = "MTS Presentation diagramm"
* #SCTPOCC-1269489004 ^property[0].code = #status
* #SCTPOCC-1269489004 ^property[0].valueCode = #draft
* #SCTPOCC-1269489004 ^property[1].code = #effectiveDate
* #SCTPOCC-1269489004 ^property[1].valueDateTime = "2023-12-30"
* #SCTPOCC-713012003 "ESI-Triagefaktoren" "713012003:116680003=1269489004 |Assessment using Emergency Severity Index |:|Is a|=|Chief complaint|"
* #SCTPOCC-713012003 ^designation[0].language = #en-US
* #SCTPOCC-713012003 ^designation[0].use.system = "http://snomed.info/sct"
* #SCTPOCC-713012003 ^designation[0].use.code = #900000000000013009
* #SCTPOCC-713012003 ^designation[0].use.display = "Synonym"
* #SCTPOCC-713012003 ^designation[0].value = "ESI Triage factors"
* #SCTPOCC-713012003 ^property[0].code = #status
* #SCTPOCC-713012003 ^property[0].valueCode = #draft
* #SCTPOCC-713012003 ^property[1].code = #effectiveDate
* #SCTPOCC-713012003 ^property[1].valueDateTime = "2023-12-30"
// Ergänzt am 20.12.2026: ersetzt den postkoordinierten Ausdruck, der bisher direkt als SNOMED-CT-Code im Value Set Aufenthaltsorte stand.
* #SCTPOCC-706643005 "Behandlungsplatz mit Monitoring" "224886008:116682006=706643005 |Treatment room|:|Uses equipment|=|Patient monitoring system module|"
* #SCTPOCC-706643005 ^designation[0].language = #en-US
* #SCTPOCC-706643005 ^designation[0].use.system = "http://snomed.info/sct"
* #SCTPOCC-706643005 ^designation[0].use.code = #900000000000013009
* #SCTPOCC-706643005 ^designation[0].use.display = "Synonym"
* #SCTPOCC-706643005 ^designation[0].value = "Treatment room with patient monitoring"
* #SCTPOCC-706643005 ^property[0].code = #status
* #SCTPOCC-706643005 ^property[0].valueCode = #draft
* #SCTPOCC-706643005 ^property[1].code = #effectiveDate
* #SCTPOCC-706643005 ^property[1].valueDateTime = "2026-12-20"
