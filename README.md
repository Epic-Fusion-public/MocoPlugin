# MOCO plugin for Microsoft 365 Copilot Cowork

A community plugin that connects **Microsoft 365 Copilot Cowork** to your **MOCO** account through MOCO's official MCP server. People can ask Cowork in plain language about project budgets, profitability, utilisation and planning, tracked hours, invoices, expenses, leads and offers. Each person signs in with their own MOCO login, so MOCO's permissions always apply.

This is **not an official MOCO product**. It was created by Epic Fusion AG (idea and first version: Andreas; further development and testing: Solomiia) and shared with the MOCO community.

*Deutsch: siehe [unten](#deutsch).*

## What's inside

| Part | What it does |
|---|---|
| `template/manifest.json` | Microsoft 365 app manifest: name, icons, skill and connector |
| `template/skills/moco-auswertungen/SKILL.md` | Instructions for Copilot: which MOCO tools to use, how to calculate, output format, guardrails (no mass changes, no employee rankings, confirmation before every change) |
| Connector | Official MOCO MCP server at `https://<account>.mocoapp.com/mcp` |
| `build.ps1` | Fills in your values and builds an upload-ready ZIP |

## Requirements

- Microsoft 365 Copilot licences and Copilot **Cowork** enabled (spending policy with an Azure subscription)
- An admin who can upload custom apps in the Microsoft 365 admin center
- In MOCO: **Einstellungen › Account › KI › "Anbindung per MCP"** switched on. Write access is a separate checkbox there; leave it off if Cowork should only read.
- PowerShell 7 (Windows, macOS or Linux) or Windows PowerShell 5.1

## Build your package

1. Run `./build.ps1` once. It creates `config.json` from `config.example.json`.
2. Fill in `config.json`:

   | Field | Example | Notes |
   |---|---|---|
   | `account` | `mycompany` | Only the subdomain of `mycompany.mocoapp.com` |
   | `company` | `Muster` | Used in the skill texts ("Bei Muster liegen Projekte … in MOCO") |
   | `publisher` | `Muster AG` | Shown as publisher in the admin center |
   | `nameShort` / `nameFull` | `MOCO` / `MOCO für Copilot Cowork` | Name users see under Plugins (max. 30 / 100 characters) |
   | `version` | `1.0.0` | Raise it for every update |
   | `websiteUrl`, `privacyUrl`, `termsUrl` | `https://…` | Required by Microsoft, must be https |
   | `appId` | *(leave empty)* | Generated on the first build and saved. **Keep it** – updates must use the same ID |
   | `iconDir` | *(optional)* | Folder with your own `color.png` (192×192) and `outline.png` (32×32, white on transparent) |

3. Run `./build.ps1` again. The ZIP is written to `dist/`.

Want a test and a production plugin side by side? Use two config files (e.g. `config-lab.json` with your MOCO test account and `nameShort: "MOCO (Lab)"`) and build with `./build.ps1 -Config ./config-lab.json`. Each gets its own app ID.

## Upload and roll out

1. **Microsoft 365 admin center › Copilot › Agents › Upload custom app** → upload the ZIP.
2. Publish it to a specific group first (not "All users").
3. Users: in Cowork, switch on the plugin under **Plugins**, then ask a first MOCO question, e.g. «Mit welchem MOCO-Benutzer bin ich verbunden?». Cowork shows a **Verbinden** card; sign in with your own MOCO login (the address must end in `<account>.mocoapp.com`).

**Updating:** raise `version`, rebuild, then open the existing plugin under **Agents › Tools › Plugins** and update it there ("Upload custom app" refuses an existing app ID). Cowork can take 15–20 minutes to pick up the new version, and **every user has to sign in to MOCO again** after an update.

## Known limits

- **Swiss/German edition:** the skill answers in Swiss format (CHF, `12'500`, «ss» instead of «ß», dates `TT.MM.JJJJ`) and its examples are German. Adjust `SKILL.md` for other conventions.
- **Budget consumption** is calculated by Copilot (billable hours × rate), because MOCO's profitability report returns no consumed amount. Spot-check against MOCO.
- **Capacity** needs MOCO's employment data; users without that permission see capacity as "nicht verfügbar".
- **Triggering:** if Cowork doesn't use MOCO for a question, adding "in MOCO" to the prompt helps.
- Deleting via MCP is not possible – MOCO does not offer delete tools.
- Works only in **Cowork**, not in regular Copilot Chat.

## Contributing

Issues and pull requests are welcome – for example other output formats, more languages in the skill, or new MOCO tools once MOCO adds them to its MCP server. Please never include real MOCO data (names, customers, amounts) in issues, screenshots or test files.

## Licence

[MIT](LICENSE) © Epic Fusion AG. MOCO is a trademark of its respective owner; this project is not affiliated with or endorsed by MOCO.

---

## Deutsch

Community-Plugin, das **Microsoft 365 Copilot Cowork** über den offiziellen MCP-Server mit **MOCO** verbindet. Jede Person meldet sich mit dem eigenen MOCO-Login an; es gelten immer die MOCO-Rechte. **Kein offizielles MOCO-Produkt.** Entwickelt von der Epic Fusion AG (Idee und erste Version: Andreas; Weiterentwicklung und Tests: Solomiia).

**Kurzanleitung**
1. `./build.ps1` ausführen – erstellt `config.json`.
2. In `config.json` MOCO-Subdomain (`account`), Firmenname, Herausgeber, Name, Version und die drei https-Links eintragen. `appId` leer lassen; sie wird beim ersten Build erzeugt und gespeichert – **für Updates unbedingt behalten**.
3. `./build.ps1` erneut ausführen → ZIP liegt in `dist/`.
4. Microsoft 365 Admin Center › Copilot › Agents › Upload custom app → zuerst nur für eine Gruppe veröffentlichen.
5. In MOCO unter Einstellungen › Account › KI «Anbindung per MCP» aktivieren (Schreibzugriff separat).
6. In Cowork unter Plugins einschalten, erste MOCO-Frage stellen, auf **Verbinden** klicken und mit dem eigenen MOCO-Login anmelden.

Bei Updates `version` erhöhen und das bestehende Plugin unter Agents › Tools › Plugins aktualisieren. Danach müssen sich alle Benutzer neu mit MOCO verbinden.
