# gss-core

Shared core for every GSS Labs app.

| Folder | Content | Status |
|---|---|---|
| `gic/` | GIC v1, the GSS Integration Contract: app manifest template, analytics event catalogue, pre-release checklist | Approved by Owner 2026-12-12 (G001-DEC-01); thresholds provisional |
| `packages/gss_core/` | Flutter package for ads, consent, analytics and age handling (GIC-2) | Not started |

## Rules

- Every app repo (`a00x-<slug>`) copies `gic/gss-app.template.yaml` to its root as `gss-app.yaml` and may only send events listed in `gic/events.yaml`.
- Changes to anything under `gic/` are contract changes: one pull request, Owner approval, and a version bump in `gic/README.md`.
- No secrets, keys or account identifiers in this repo.
- Internal journals and history never ship inside an app build.

Design source: G-001 specification (internal).
