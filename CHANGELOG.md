# Changelog

All notable changes in `Omniqr_SAAS_antigravity` are recorded here in reverse chronological order.
Existing production deployments and legacy backup archives (`OmniQr-Safelane-Project`, ZIPs) remain untouched.

## [Unreleased / Final Handover Polish] — 2026-12-22
### Added
- `assets/brand-banner.svg`: OmniQR Live editorial navy/teal/cream banner (`"OmniQR Live — Every Scan, Safely Connected."`).
- `config.js`: `BRAND` metadata and lean-mode `PLANS` block (`FREE_1Y_DAYS = 365`, editable `TIERS`, `computeEntitlement()` helper).
- `dashboard.html`: Post-login **Your Plan & Entitlement** panel showing 1-Year Free status, start/expiry dates, remaining days, and editable tier preview (hidden on all public pages).
- `README.md`: 0–150 user lean mode guide, staging Apps Script deploy instructions, 4-step demo script, and Git rollback commands.
- `docs/MIGRATION_PLAN.md`: Trigger criteria and architecture for migrating Sheets/Apps Script → PostgreSQL/Supabase + RLS + webhooks.
- `CHANGELOG.md`: Release and rollback history.

### Changed
- `index.html`: Wired `assets/brand-banner.svg` and `"OmniQR Live — Every Scan, Safely Connected."` tagline while keeping the cream editorial layout and `?tag=OMN-XXX-XXX` lookup intact.

## [`9c50d86`] — 2026-12-22
`feat: add backend scaffold, SCHEMA.md, OTP login, and owner dashboard`
- Added `backend/` scaffold: `appsscript.json`, `Code.gs`, `AuthFlow.gs`, `RegisterFlow.gs`, `AlertFlow.gs`, `WhatsAppService.gs` (all secrets/Sheet IDs from `PropertiesService`, `WHATSAPP_ENABLED` flag with `MailApp` fallback).
- Added `docs/SCHEMA.md` documenting all Sheet tabs, exact headers, canonical enums, API contracts, and safe deployment guide.
- Added `login.html` (Email OTP login) and `dashboard.html` (`ACTIVE` / `PAUSED` toggle + IST `Alert_Logs` history).
- Added `Owner Login` navigation link on `index.html` and updated `card.html` edit link to `login.html`.

## [`3801633`] — 2026-12-22
`fix: add shared config.js and targeted frontend safety fixes`
- Added shared `config.js` (single `API_URL`, category map, unified route enums, feature flags, validation helpers).
- Unified 3-digit zero-padding (`OMN-XXX-001`) and category-prefix validation across all 5 HTML pages.
- Replaced blind `no-cors` POSTs in `activate.html` and `review.html` with CORS-readable response handling.
- Hardened `alert.html`: removed silent fallback to `OMN-VEH-001`, blocked `#sendBtn` on unactivated/`PAUSED`/invalid tags, locked category chips on non-preview scans, separated `RATE_LIMITED_10M` toast from green success modal, and added `try/catch` + debounce on `report_abuse`.
- Fixed `card.html` XSS risk (`textContent` DOM rendering) and added `https://` URL validation in `review.html`.
- Removed internal Sheet tab names (`Owners_*`, `Rejection_Logs`) from UI copy and updated `"ACTIVED/SOLD"` to `"ACTIVATED / SOLD"` in `index.html`.

## [`888643e`] — 2026-12-22
`chore: baseline V2 pilot frontend`
- Initialized Git repository on `main` with clean `.gitignore`.
- Committed untouched 5-file V2 pilot baseline (`index.html`, `activate.html`, `alert.html`, `card.html`, `review.html`).
