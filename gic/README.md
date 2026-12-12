# G-001 · GIC v1 — GSS Integration Contract (approved by Owner 2026-12-12)

Spec: G-001 v2.0 Claude Doc https://claude.ai/artifact/1DxcqASJpLP2RB35uhSVUZ (section "Hợp đồng tích hợp GIC v1").
Status: APPROVED by Owner 2026-12-12 11:12 (G001-DEC-01). Thresholds and scores stay PROVISIONAL. Source of truth: this repo (moved from the project shared folder on 2026-12-12).

Files
- `gss-app.template.yaml` — GIC-1 app identity manifest (copy to each app repo root as `gss-app.yaml`).
- `events.yaml` — GIC-3 analytics event catalogue (allow-list used by gss_core and gic-check).
- `prerelease-checklist.md` — GIC gate checklist, run before every store release.

The 9 clauses: GIC-1 identity · GIC-2 gss_core package · GIC-3 events · GIC-4 ad naming ·
GIC-5 console links · GIC-6 privacy and age · GIC-7 versions and releases · GIC-8 cost tags ·
GIC-9 conformance checks (CI gic-check + daily G-001 check, score < 90 → rule R-08).
