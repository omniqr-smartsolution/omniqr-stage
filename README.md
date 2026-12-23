# OmniQR Live — Every Scan, Safely Connected.

Privacy-first **LIVE CARD (QR)** platform for vehicles, kids, elders, pets, doors, keys, bags, digital cards, and reviews — built for fast public coordination and emergency response **without exposing personal phone numbers or home addresses**.

> **Current Stage — 0–150 Users Lean Mode**
> This repository is optimized for low-cost founder validation on static HTML + Google Apps Script + Google Sheets.
> **Custom domain, full visual redesign, and PostgreSQL/Supabase migration intentionally happen *after* pilot validation.**

---

## 1. Repository Structure

| Path | Purpose |
|---|---|
| `index.html` | Hub, brand banner (`assets/brand-banner.svg`), tag availability checker, sample directory |
| `activate.html` | Self-activation form with availability pre-check, prefix validation, and real response handling |
| `alert.html` | Public scan alert page (EN/HI options, opt-in GPS, 10-min lock, pause/unactivated guard, abuse report) |
| `card.html` | `FolioID` digital contact card (`CRD`) + `.vcf` export (XSS-safe DOM rendering) |
| `review.html` | `EchoPulse` review preset picker (`REV`) + verified `https://` Google Review redirect |
| `login.html` | Owner Email OTP login (`MailApp` live; WhatsApp OTP behind flag) |
| `dashboard.html` | Owner console: tag list, `ACTIVE` / `PAUSED` toggle, post-login **1-Year Free** plan & tier preview, IST alert history |
| `config.js` | Single source of truth: `API_URL`, `BRAND`, `FEATURES`, `PLANS` (`FREE_1Y_DAYS = 365`), `CATEGORIES`, `ROUTES`, helpers |
| `assets/brand-banner.svg` | OmniQR Live header banner (editorial navy/teal/cream palette) |
| `backend/` | Apps Script modules (`Code.gs`, `AuthFlow.gs`, `RegisterFlow.gs`, `AlertFlow.gs`, `WhatsAppService.gs`, `appsscript.json`) |
| `docs/SCHEMA.md` | Sheet tabs, exact column headers, `PropertiesService` keys, and API contracts |
| `docs/MIGRATION_PLAN.md` | Roadmap trigger & architecture for moving to PostgreSQL/Supabase + RLS + webhooks |
| `CHANGELOG.md` | Release and commit history |

---

## 2. Feature Flags & Lean Entitlement (`config.js`)

| Setting | Default | Meaning |
|---|---|---|
| `EMAIL_OTP_ENABLED` | `true` | Live Phase-1 Email OTP login via `MailApp` |
| `WHATSAPP_ENABLED` | `false` | Phase-2 WhatsApp Cloud API adapter (falls back to `MailApp` on failure) |
| `BILLING_STUB` | `true` | No payment collection; billing webhook returns stub success |
| `FREE_1Y_DAYS` | `365` | Founding 1-Year Free entitlement shown **only after login** on `dashboard.html` |
| `MASKED_CALL_ENABLED` | `false` | Phase-2 stub |
| `LIVE_LOCATION_ENABLED` | `false` | Phase-2 stub |
| `PHOTO_SHARING_ENABLED` | `false` | Phase-2 stub |
| `SOS_API_ENABLED` | `false` | Phase-2 stub |

Edit prices or tier labels inside `PLANS.TIERS` in `config.js` without changing any HTML or backend code.

---

## 3. Staging Apps Script Deploy (Do NOT Overwrite Live Pilot First)

1. Create a **new blank Google Sheet** (staging) and copy its Spreadsheet ID.
2. Create a **new Apps Script project** (staging) and copy all files from `backend/`:
   - `Code.gs`, `AuthFlow.gs`, `RegisterFlow.gs`, `AlertFlow.gs`, `WhatsAppService.gs`, `appsscript.json`
3. Open **Project Settings → Script Properties** and add:
   - `SHEET_ID` = your staging Google Sheet ID
   - `OTP_PEPPER` = any random 32+ character string
   - Optional flags: `WHATSAPP_ENABLED` (`false`), `EMAIL_OTP_ENABLED` (`true`), `BILLING_STUB` (`true`)
4. Click **Deploy → New deployment → Web app**:
   - Execute as: **Me**
   - Who has access: **Anyone**
5. Copy the **staging** `/exec` URL and open `<STAGING_URL>?action=health` — confirm `ok: true` and `WHATSAPP_ENABLED: false`.
6. Temporarily update `API_URL` in `config.js` to the staging URL for testing (revert before pushing if not ready for production).

See [docs/SCHEMA.md](docs/SCHEMA.md) for exact tab headers and API contracts.

---

## 4. 4-Step Live Demo Script (5 Minutes)

1. **Check & Discover (`index.html`):** Enter `omn-veh-1` (auto-pads to `OMN-VEH-001`) to show live availability check and masked-privacy positioning.
2. **Activate (`activate.html`):** Bind `OMN-VEH-001` with a test email; show prefix lock, one-time guard, and immediate confirmation (`Owner_Directory` + email confirmation).
3. **Scan & Cooldown (`alert.html?tag=OMN-VEH-001`):** Send one alert (opt-in GPS stays OFF by default), receive the email alert, then retry immediately to show the 10-minute cooldown lock.
4. **Pause & Audit (`login.html` → `dashboard.html`):** Log in with Email OTP, point out the **1-Year Free (365 days)** post-login entitlement + IST alert history, click **Pause Alerts**, and reload `alert.html?tag=OMN-VEH-001` to show `#sendBtn` disabled in real time.

---

## 5. Rollback Commands

All checkpoints are safe on `main`:

| Checkpoint | Commit | Description |
|---|---|---|
| Untouched V2 pilot baseline | `888643e` | `chore: baseline V2 pilot frontend` |
| Shared config + bug fixes | `3801633` | `fix: add shared config.js and targeted frontend safety fixes` |
| Backend scaffold + OTP/Dashboard | `9c50d86` | `feat: add backend scaffold, SCHEMA.md, OTP login, and owner dashboard` |

```bash
# View commit history
git log --oneline

# Safely inspect an older version without losing current work
git checkout -b rollback-check 9c50d86

# Revert only the latest commit safely (creates a new undo commit)
git revert HEAD

# Emergency restore of a single file from baseline
git checkout 888643e -- index.html
```

---

## 6. Guardrails & Next Phase Triggers

- Never commit `.env`, `.clasprc.json`, raw Sheet IDs, admin keys, or WhatsApp Bearer tokens.
- Keep `OmniQr-Safelane-Project` and archive ZIPs untouched as cold backups.
- Only enable `WHATSAPP_ENABLED = true` after verifying Cloud API template specs & fallback delivery in staging.
- Move to **custom domain, full redesign, and PostgreSQL/Supabase** only after hitting the validation triggers in [docs/MIGRATION_PLAN.md](docs/MIGRATION_PLAN.md).
