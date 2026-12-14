# Registermeldungen - AKTIN Notfalldokumentation v2.0.0

## Registermeldungen

### Registermeldungen als Questionnaires

Hier sind die für AKTIN definierten spezifischen Registerauszügen (Exports) gelistet. Sie gehören zum Szenario [Notaufnahme](emergencydepartment.md). Deren technische Umsetzung wird in AKTIN grundsätzlich durch summarische, spezifische und agile **Fragebögen (Questionnaires)** bewerkstelligt. Sie werden aus den verfügbaren Daten der AKTIN-Akte Notfalldokumentation vorbefüllt (pre-populate) und könnten bei Bedarf interaktiv ergänzt werden.

Zur Erläuterung des Prinzips der klassische Registermeldung in FHIR ist – neben den tatsächlichen Registermeldungen hier – auch ein kurzes Questionnaire-Beispiel "Ersteinschätzung" als Erläuterung aufgeführt, das für die Versorgung bzw. Register nicht implementiert wird.

Für das Szenario [Präklinische Notfalldokumentation](scenarios.md#praeklinik) ist zusätzlich das Questionnaire **Erfassung Notfalleinsatzprotokoll** aufgeführt. Es ist keine Registermeldung, sondern bildet die Erfassung des Gesamtdatensatzes DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1 im Primärsystem des Einsatzteams ab.

| | |
| :--- | :--- |
| **Name** | **Beschreibung** |
| [**AKTIN_Erfassung_Notfalleinsatzprotokoll**](Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.md) | Erfassung aller 262 Datenelemente des Gesamtdatensatzes durch das Einsatzteam. Pflichtfelder laut Spezifikation haben die Mindestkardinalität 1, Mehrfachfelder die Höchstkardinalität *. Datensatz: DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Abgeleitet aus der ART-DECOR-Transaktion „Erfassung Notfalleinsatzprotokoll“ (2.16.840.1.113883.2.6.60.9.4.13). |
| [**Beispiel_Registermeldung_Ersteinschatzung**](Questionnaire-aktin-qq-ersteinschatzung.md) | AKTIN Registermeldung als Questionnaire: Ersteinschätzung, Beispiel nicht zur Implementierung. Szenario mit Datenelementen aus dem Datensatz Notfalldokumentation (2025) als kleine Beispiel-Registermeldung. Entwickelt durch die Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI), das Aktionsbündnis für Informations- und Kommunikationstechnologie in Intensiv- und Notfallmedizin (AKTIN), die Universität Magdeburg und dem RWTH Aachen, dem Robert-Koch-Institut (RKI) und HL7 Deutschland. |
| [**AKTIN_Registermeldung_NoKeda**](Questionnaire-aktin-qq-nokeda.md) | AKTIN Registermeldung als Questionnaire: NoKeda. Szenario mit Datenelementen aus dem Datensatz Notfalldokumentation (2025) zur Übermittlung der Daten für NoKeda. Entwickelt durch die Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI), das Aktionsbündnis für Informations- und Kommunikationstechnologie in Intensiv- und Notfallmedizin (AKTIN), die Universität Magdeburg und dem RWTH Aachen, dem Robert-Koch-Institut (RKI) und HL7 Deutschland. |

