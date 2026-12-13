# gss-core

Shared core for every GSS Labs app.

| Folder | Content | Status |
|---|---|---|
| `gic/` | GIC v1, the GSS Integration Contract: app manifest template, analytics event catalogue, pre-release checklist | Approved by Owner 2026-12-12 (G001-DEC-01); thresholds provisional |
| `tools/gic_check.py` + `.github/workflows/gic-check.yml` | GIC-9 conformance check. Runs on every pull request here; exits 1 on a critical finding. The script is a copy from the gss-joryu-brain skill, do not edit it here | Running |
| `packages/gss_core/` | Flutter package for ads, consent, purchases, analytics, age handling and stickers (GIC-2) | 0.1.0, extracted from A004 |

## Checking an app

```
python3 tools/gic_check.py <app>/gss-app.yaml gic/events.yaml [--code <app>/lib]
```

The template itself reports one major finding (placeholder `name`), which is expected.

## Rules

- Every app repo (`a00x-<slug>`) copies `gic/gss-app.template.yaml` to its root as `gss-app.yaml` and may only send events listed in `gic/events.yaml`.
- Changes to anything under `gic/` are contract changes: one pull request, Owner approval, and a version bump in `gic/README.md`.
- No secrets, keys or account identifiers in this repo.
- Internal journals and history never ship inside an app build.

Design source: G-001 specification (internal).
