# GIC prerelease checklist (per app, per store release) — G-001 v2.0

Code (AI dev, CI enforces with gic-check)
- [ ] `gss-app.yaml` complete; `hypothesis` written and locked
- [ ] `gss_core` >= minimum version; gic-check green
- [ ] Ad units named `<A00x>_<format>_<placement>`, listed in manifest with SCR id; no hard-coded or test ad IDs in release
- [ ] Every event name in code exists in `events.yaml`; no user_id, email, location or advertising ID in events
- [ ] AndroidManifest declares all 4 consent-mode defaults (ad_storage/ad_user_data/ad_personalization = eu_consent_policy)
- [ ] UMP shown in EEA/UK/CH; ATT on iOS before IDFA; under 13 → analytics_storage denied
- [ ] Target API meets current Play requirement (API 36 from 2026-08-31)

Consoles (Owner clicks once per app; AI prepares)
- [ ] Own Firebase project `gsslabs-a00x-<slug>`; BigQuery daily export ON
- [ ] AdMob app linked to Firebase; impression-level ad revenue ON
- [ ] app-ads.txt verified; store "developer website" uses the company domain
- [ ] G-001 service account: Play Console view reports + financial data; BigQuery Data Viewer on the app dataset
- [ ] Data safety / App Privacy drafted from the shared gss_core data–partner table

Release
- [ ] Git tag `a00x-vX.Y.Z`, CHANGELOG entry, release notes in users' language
- [ ] Staged rollout plan 5% → 20% → 100%; G-001 release record (D-50) created
