# Changelog

## 1.0.0 – first public release

Based on the plugin Epic Fusion AG runs internally (internal version 1.0.2), tested with 34 lab test cases.

- Skill `moco-auswertungen`: budgets, profitability, utilisation and planning, hours, missing time entries, invoices and payments, expenses and purchase inbox, leads and offers
- Works without the word "MOCO" in the question
- Guardrails: confirmation before every change, no mass changes, no ranking of employees, no API keys in chat, MOCO data only
- Swiss/German output format (CHF, `12'500`, «ss», `TT.MM.JJJJ`)
- `build.ps1`: builds an upload-ready package for any MOCO account, generates and keeps the app ID
