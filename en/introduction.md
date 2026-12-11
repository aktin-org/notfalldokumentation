# Einführung - AKTIN Notfalldokumentation v2.0.0

## Einführung

### Einleitung

#### Rationale

Über die Beteiligung von deutschen Krankenhäusern an der Notfallversorgung existierten lange Zeit keine bundesweiten Daten. Außer lokalen oder stichprobenhaften Datenerhebungen (vgl. z. B. van Herwerden, Michael C. MD et al: Emergency Department Triage, Transfer Times, and Hospital Mortality of Patients Admitted to the ICU: A Retrospective Replication and Continuation Study, in Critical Care Medicine https://journals.lww.com/ccmjournal/fulltext/9900/emergency_department_triage,_transfer_times,_and.364.aspx) im Rahmen von einzelnen Umfragen oder Studien waren keine regelmäßigen und einrichtungsübergreifenden Datensammlungen in der klinischen Notfallmedizin vorhanden.

Ab 2013 wurde in dem vom Bundesministerium für Bildung und Forschung - BMBF geförderten Verbundforschungsprojekt **Verbesserung der Versorgungsforschung in der Akutmedizin in Deutschland durch den Aufbau eines Nationalen Notaufnahmeregisters**, kurz **AKTIN**, die Grundlagen für ein nationales Notaufnahmeregister erarbeitet. Die Basis des Projektes war das von der Sektion Notaufnahmeprotokoll der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI) entwickelte (Papier-)Protokoll für eine standardisierte, strukturierte Dokumentation in der Notaufnahme. Um für verschiedene Fragestellungen relevanten Daten zusammenführen zu können, wurde dezentrale IT-Infrastruktur aufgebaut. Bei dieser IT-Architektur bleiben die Daten in den einzelnen Kliniken und damit im Behandlungskontext. Erfolgt eine Anfrage für eine wissenschaftliche Fragestellung, so werden, unter Wahrung des Datenschutzes, nur die erforderlichen Daten zusammengeführt.

#### Zwei Szenarien entlang der Rettungskette

Der Leitfaden beschreibt zwei Szenarien. Hintergrund, Entwicklung und Umsetzung stehen jeweils auf einer eigenen Seite:

* **[Notaufnahme](emergencydepartment.md)**: Geschichte des Datensatzes Notaufnahme, die heutigen Implementierungen und Infrastrukturen, die Weiterentwicklungen und der Weg von den CDA-Leitfäden zu FHIR.
* **[Präklinische Notfalldokumentation](prehospital.md)**: DIVI-Notfalleinsatzprotokoll und MIND, der harmonisierte Datensatz 7.1 und die schrittweise Überführung in die AKTIN Akte „Notfalldokumentation“.

Die Datenelemente beider Szenarien zeigt die Seite [Datenmodelle und Szenarien](scenarios.md).

#### Quellen

Die Quellen zu den beiden Szenarien stehen auf den Seiten [Notaufnahme](emergencydepartment.md#quellen) und [Präklinische Notfalldokumentation](prehospital.md#quellen). Zur AKTIN-Initiative und zum Notaufnahmeregister:

* Brammen D, Greiner F, Kulla M, Otto R, Schirrmeister W, Thun S et al.: AKTIN – The German Emergency Department Data Registry – real-time data from emergency medicine. Implementation and first results from 15 emergency departments with focus on Federal Joint Committee's guidelines on acuity assessment (Artikel in deutscher Sprache). Med Klin Intensivmed Notfmed 2022;117(1):24-33. [doi:10.1007/s00063-020-00764-2](https://doi.org/10.1007/s00063-020-00764-2)
* Walcher F, Kulla M, Klinger S, Röhrig R, Wyen H, Bernhard M et al.: Standardized documentation in emergency departments with the core dataset of the DIVI (Artikel in deutscher Sprache). Unfallchirurg 2012;115(5):457-463. [doi:10.1007/s00113-012-2220-1](https://doi.org/10.1007/s00113-012-2220-1)
* Kombeiz A, Bienzeisler J, Ehrentreich S, Röhrig R, Majeed RW: Local Approval Processes in a Federated and Distributed Research Infrastructure – Lessons Learned from the AKTIN-Project. Stud Health Technol Inform 2023;302:362-363. [doi:10.3233/SHTI230141](https://doi.org/10.3233/SHTI230141)
* Otto R, Blaschke S, Schirrmeister W, Drynda S, Walcher F, Greiner F: Length of stay as quality indicator in emergency departments: analysis of determinants in the German Emergency Department Data Registry (AKTIN registry). Intern Emerg Med 2022;17(4):1199-1209. [doi:10.1007/s11739-021-02919-1](https://doi.org/10.1007/s11739-021-02919-1)
* Boender TS, Cai W, Schranz M, Kocher T, Wagner B, Ullrich A et al.: Using routine emergency department data for syndromic surveillance of acute respiratory illness, Germany, week 10 2017 until week 10 2021. Euro Surveill 2022;27(27). [doi:10.2807/1560-7917.ES.2022.27.27.2100865](https://doi.org/10.2807/1560-7917.ES.2022.27.27.2100865)
* [AKTIN@NUM: Betrieb einer AKTIN-Infrastruktur und des Notaufnahmeregisters](https://www.netzwerk-universitaetsmedizin.de/projekte/aktinnum), Netzwerk Universitätsmedizin
* [AKTIN e. V.](https://aktin.org)

