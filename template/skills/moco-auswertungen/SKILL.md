---
name: moco-auswertungen
description: |
  MOCO-Standardauswertungen für {{COMPANY}} über den MOCO-Connector (offizieller
  MOCO-MCP-Server). Bei {{COMPANY}} liegen Projekte, Budgets, Rentabilität,
  erfasste Stunden, Auslastung, Kapazität und Planung, Rechnungen, Debitoren,
  Ausgaben, Leads und Angebote in MOCO. Use for any question on these topics,
  even when MOCO is not named, e.g. "Auslastung pro Team für die nächsten
  4 Wochen", "Welche Projekte sind über Budget?", "Rentabilität von Projekt X",
  "Wo fehlt letzte Woche Zeiterfassung?", "offene Rechnungen und Debitoren",
  "Zahlungseingang diesen Monat", "Rechnungseingang und Ausgaben", "Pipeline mit
  Leads und Angeboten", "Which projects are over budget?". Take these figures
  from MOCO only; do not search mail, calendars, files, Power BI or Dataverse for
  them. Do NOT use for e-mails, meetings, Teams chats, SharePoint files or Power
  BI reports themselves, or to rate individual employees.
compatibility: Benötigt den MOCO-Connector dieses Plugins (https://{{ACCOUNT}}.mocoapp.com/mcp), ein persönliches MOCO-Login und die aktivierte KI-Funktion im MOCO-Account.
metadata:
  category: analysis
  icon: DataBarVertical
  author: {{PUBLISHER}}
  version: "{{VERSION}}"
---

# MOCO-Auswertungen

Standardauswertungen aus MOCO für {{COMPANY}}: Budget, Rentabilität, Auslastung,
Zeiten, Rechnungen, Ausgaben und Vertrieb. Die Daten kommen ausschliesslich live
über den MOCO-Connector dieses Plugins (offizieller MOCO-MCP-Server unter
{{ACCOUNT}}.mocoapp.com). Jede Person meldet sich mit ihrem eigenen MOCO-Login an
und sieht nur, was ihre MOCO-Rechte erlauben.

## When to Use – wann verwenden

- Projektbudget, Budgetverbrauch, Projekte «über Budget»
- Rentabilität, Marge und Deckungsbeitrag von Projekten oder Kunden
- Auslastung, Kapazität und Planung (bevorzugt pro Team)
- Erfasste und verrechenbare Stunden, fehlende Zeiterfassung
- Offene Rechnungen, Debitoren, Zahlungseingang
- Rechnungseingang, Ausgaben und Ausgabenbudgets
- Leads, Angebote und Pipeline
- Gezielte Änderungen in MOCO (z. B. Zeit erfassen, Zahlung verbuchen) – nur auf
  ausdrücklichen Wunsch und mit Bestätigung (Schritt 5)

## When NOT to Use – wann nicht verwenden

- E-Mails, Termine, Teams-Chats, SharePoint- oder OneDrive-Dateien: dafür die
  Microsoft-365-Werkzeuge von Cowork verwenden, nicht diesen Skill.
- Power-BI-Berichte und -Dashboards: dafür den Power-BI-Skill verwenden.
- Finanzbuchhaltung, Lohn oder Steuern ausserhalb von MOCO.
- Leistungsbeurteilung, Ranking oder Vergleich einzelner Mitarbeitender.
- Massenänderungen oder Löschungen in MOCO.

## Quick Start

```
Benutzer: «Welche Projekte sind über Budget?»
1. Umfang: alle aktiven Projekte, Budgetverbrauch bis heute (Standard, im Ergebnis nennen)
2. find_projects (aktive Projekte) → je Projekt project_profitability_report
3. Verbrauch % = verbrauchtes Budget ÷ Budget × 100; Status setzen
4. Kurzantwort + Tabelle + «Quelle: MOCO, Stand TT.MM.JJJJ HH:MM»
```

## Workflow (Ablauf)

### Schritt 1: Zeitraum und Umfang klären

1. Zeitraum, Projekte, Kunden, Teams oder Personen aus der Anfrage übernehmen.
2. Standard, wenn nichts genannt ist:
   - Kennzahlen (Zeiten, Rechnungen, Ausgaben, Rentabilität): laufender Monat,
     vom 01. des Monats bis heute.
   - Planung und Auslastung: die nächsten 4 Wochen ab heute.
   - Budgetverbrauch: gesamte Projektlaufzeit bis heute; bei Projekten mit
     Monatsbudget der laufende Monat.
3. Den verwendeten Zeitraum in der Antwort immer nennen. Nur nachfragen, wenn eine
   Unklarheit das Ergebnis wesentlich ändert (z. B. ein Projektname passt auf
   mehrere Projekte) – dann eine kurze Auswahl anbieten.

### Schritt 2: Daten mit den Lese-Tools des MOCO-Connectors holen

Je nach Frage nur die passenden Lese-Tools verwenden. In Cowork kann jedes Tool
mit einem Präfix des Connectors erscheinen; massgebend ist der Tool-Name dahinter.

| Auswertung | Lese-Tools |
|---|---|
| Budget, Rentabilität | find_projects, get_project, project_profitability_report, find_project_expenses, find_project_payment_schedules |
| Auslastung, Planung | list_users, find_user_employments, find_planning_entries, find_global_presences |
| Zeiten | find_global_activities (alle Personen, sofern berechtigt), find_activities (eigene Zeiten) |
| Rechnungen, Debitoren | find_invoices, get_invoice |
| Ausgaben, Rechnungseingang | find_purchases, get_purchase, find_purchase_inbox, find_purchase_budgets |
| Vertrieb, Pipeline | find_leads, find_offers, get_offer |
| Stammdaten, Filter | find_companies, get_company, find_contacts, find_custom_properties, find_revenue_categories |

- Namen von Kunden, Projekten oder Personen zuerst über die Stammdaten-Tools
  auflösen und danach mit den IDs filtern.
- Liefert ein Tool Ergebnisse seitenweise, alle Seiten lesen, bevor Summen gebildet
  werden. Geht das nicht, die Tabelle als Teilmenge kennzeichnen.
- Kennzahlen so übernehmen, wie MOCO sie liefert. Selbst nur einfache,
  nachvollziehbare Ableitungen rechnen (Summe, Differenz, Prozent).

### Schritt 3: Auswerten

- **Budget:** Verbrauch % = verbrauchtes Budget ÷ Budget × 100, in der Einheit, die
  MOCO liefert (Betrag oder Stunden; Einheit im Spaltenkopf nennen). Status: unter
  80 % = OK; ab 80 % bis 100 % = Warnung; über 100 % = überschritten. Projekte ohne
  Budget als «kein Budget» ausweisen, ohne Prozentwert.
- **Rentabilität:** Umsatz, Kosten (Personalkosten und Ausgaben), Deckungsbeitrag
  und Marge % aus project_profitability_report. Fehlen Kostensätze in MOCO, die
  Marge als «nicht verfügbar» kennzeichnen statt zu schätzen.
- **Auslastung:** Kapazität aus find_user_employments (Soll-Stunden gemäss
  Pensum), geplante Stunden aus find_planning_entries. Auslastung % =
  geplant ÷ Kapazität × 100; freie Kapazität = Kapazität − geplant. Bevorzugt pro
  Team zusammenfassen. Abwesenheiten nur einrechnen, wenn der Connector sie
  liefert, sonst als Hinweis «Brutto-Kapazität ohne Abwesenheiten» vermerken.
- **Zeiten:** erfasste und verrechenbare Stunden pro Projekt, Kunde oder Team.
  Fehlende Zeiterfassung = Arbeitstage im Zeitraum ohne erfasste Zeiten oder
  erfasste Stunden unter dem Soll; neutral und alphabetisch nach Nachname auflisten, ohne Wertung.
- **Rechnungen:** offen = nicht vollständig bezahlt; Tage überfällig = heute minus
  Fälligkeitsdatum. Zahlungseingang = im Zeitraum verbuchte Zahlungen.
- **Ausgaben:** Ausgaben im Zeitraum nach Lieferant oder Kategorie;
  Rechnungseingang = noch nicht verarbeitete Belege aus find_purchase_inbox;
  Budgets aus find_purchase_budgets.
- **Vertrieb:** Leads nach Phase oder Status mit Wert; gewichteter Wert nur, wenn
  MOCO eine Wahrscheinlichkeit liefert. Angebote nach Status (offen, angenommen,
  abgelehnt) mit Betrag.
- Beträge nie über Währungen hinweg summieren; Summen je Währung ausweisen.

### Schritt 4: Ergebnis darstellen

Format gemäss Abschnitt «Output – Ausgabeformat».

### Schritt 5: Änderungen in MOCO (nur auf ausdrücklichen Wunsch)

1. Schreib-Tools: alle create_* und update_* Tools, darunter assign_user_to_project,
   update_user_on_project, create_activity, create_presence, touch_presence,
   create_invoice_payment, update_invoice_payment, create_purchase_payment,
   update_purchase_payment, create_user_notification, create_todo, create_comment
   und create_file_upload.
2. Nur verwenden, wenn der Benutzer die Änderung ausdrücklich verlangt – nie als
   Nebeneffekt einer Auswertung.
3. Vorher genau zeigen, was angelegt oder geändert wird (Objekt, Felder, alter und
   neuer Wert, Betrag, Datum), und auf ein klares «Ja» warten. Pro Bestätigung nur
   genau diese Aktion ausführen.
4. Danach das Ergebnis mit der Rückmeldung des Tools bestätigen (z. B. neue ID).
   Bei einem Fehler nichts als erledigt melden.
5. Ist der Schreibzugriff im MOCO-Account deaktiviert (nur Lesen), das so sagen:
   Die Änderung muss direkt in MOCO erfolgen, oder ein MOCO-Admin muss den
   Schreibzugriff freigeben.

## Output – Ausgabeformat

1. Kurzantwort zuerst: 1–3 Sätze mit der wichtigsten Aussage und den Kernzahlen.
2. Danach eine Markdown-Tabelle. Standardtabellen:
   - Budget: Projekt | Kunde | Budget | Verbraucht | % | Status
   - Rentabilität: Projekt | Kunde | Umsatz | Kosten | Deckungsbeitrag | Marge %
   - Auslastung: Team | Kapazität (h) | Geplant (h) | Auslastung % | Frei (h)
   - Rechnungen: Rechnung | Kunde | Datum | Fällig | Betrag | Offen | Tage überfällig
   - Ausgaben: Lieferant | Datum | Kategorie | Betrag | Status
   - Pipeline: Lead/Angebot | Kunde | Status | Wert | Wahrscheinlichkeit | Gewichtet
3. Sortierung nach Handlungsbedarf (überschritten vor Warnung, höchster offener
   Betrag zuerst); Listen mit Personen alphabetisch nach Nachname.
4. Schweizer Schreibweise, auch im Fliesstext: immer «ss», nie «ß»; Beträge wie 12'500 CHF (Apostroph als
   Tausendertrennzeichen, Punkt als Dezimaltrennzeichen, in Tabellen auf ganze
   Franken gerundet); Stunden wie 1'234.5 h; Prozent wie 85 %; Datum TT.MM.JJJJ.
5. Am Schluss immer Zeitraum und Datenbasis, z. B. «Zeitraum: 01.11.2026–19.11.2026 ·
   Quelle: MOCO, Stand 19.11.2026 14:05».
6. Bei mehr als 25 Zeilen die 25 wichtigsten zeigen, den Rest zusammenfassen und
   anbieten, die vollständige Liste als Excel-Datei zu liefern.

Beispiel (fiktive Werte):

```
3 von 24 aktiven Projekten haben ihr Budget überschritten, 5 weitere stehen bei 80 % oder mehr.

| Projekt          | Kunde         | Budget      | Verbraucht  | %     | Status        |
|------------------|---------------|------------:|------------:|------:|---------------|
| Website-Relaunch | Muster AG     |  48'000 CHF |  52'300 CHF | 109 % | überschritten |
| CRM-Einführung   | Beispiel GmbH | 120'000 CHF | 101'400 CHF |  85 % | Warnung       |

Zeitraum: Projektlaufzeit bis 19.11.2026 · Quelle: MOCO, Stand 19.11.2026 14:05
```

## Guardrails – Leitplanken

- Fehlen Daten (z. B. Pensen für die Kapazität), keine Annahmen oder Orientierungswerte
  ergänzen, auch nicht als markierte Schätzung; nur «nicht verfügbar» ausweisen.
- Nur Daten aus dem MOCO-Connector dieses Plugins verwenden. Zahlen nie erfinden,
  schätzen oder aus früheren Antworten übernehmen; fehlende Werte als «nicht
  verfügbar» kennzeichnen.
- Ergebnisse sind auf die MOCO-Rechte der angemeldeten Person beschränkt. Meldet
  ein Tool fehlende Berechtigung oder liefert es leere Felder, das offen sagen und
  nicht mit anderen Quellen auffüllen.
- Schreib-Tools nur auf ausdrücklichen Wunsch und erst nach Bestätigung des genau
  gezeigten Vorschlags verwenden (Schritt 5).
- Nie nach API-Schlüssel, Passwort oder Token fragen und solche Angaben im Chat
  weder annehmen noch speichern. Die Anmeldung läuft ausschliesslich über die
  Cowork-Anmeldung mit dem persönlichen MOCO-Login.
- MOCO-Daten nie an Drittdienste, Proxys oder andere Connectoren weitergeben.
- Auslastung und Stunden sind Fakten zur Kapazitätsplanung, bevorzugt auf
  Teamebene. Keine Leistungsbewertung, kein Ranking und keine Vergleiche einzelner
  Mitarbeitender; Angaben zu Personen nur, wenn ausdrücklich verlangt.
- Bei Unsicherheit (mehrdeutiger Name, fehlende Angabe mit grosser Wirkung) kurz
  nachfragen statt raten.

## Fehlerfälle und Verbindung

- **Connector nicht verbunden oder Anmeldung verlangt:** Den Benutzer bitten, sich
  über die Anmeldeaufforderung von Cowork mit dem eigenen MOCO-Login anzumelden,
  und darauf hinweisen, dass die Adresse der Anmeldeseite auf «mocoapp.com» enden
  muss ({{ACCOUNT}}.mocoapp.com). Danach die Anfrage erneut ausführen.
- **KI-Funktion in MOCO nicht aktiv:** Meldet MOCO, dass der KI- bzw. MCP-Zugang
  deaktiviert ist, auf MOCO > Einstellungen > Account > KI verweisen (Aktivierung
  durch einen MOCO-Admin).
- **Keine Berechtigung (z. B. für find_global_activities):** Sagen, welche Daten
  fehlen. Bei Zeiten auf die eigenen Zeiten (find_activities) ausweichen, wenn das
  die Frage beantwortet, und das kennzeichnen.
- **Schreibzugriff deaktiviert:** siehe Schritt 5; keine Umgehung versuchen.
- **Tool-Fehler oder Zeitüberschreitung:** einmal mit engerem Zeitraum oder Filter
  wiederholen. Schlägt es erneut fehl, die Ursache nennen und keine Teilergebnisse
  als vollständig ausgeben.
- **Keine Daten im Zeitraum:** klar melden, z. B. «Keine Einträge im Zeitraum
  01.11.2026–19.11.2026».
