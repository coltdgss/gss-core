# gss_core

Shared GSS Labs core for every app (GIC-2). Extracted unchanged from
`coltdgss/a004-pagebloom`, folder `lib/core/gss/`, branch `task/A004-T-026`, commit `36be88c`
(Owner decision 2026-12-12: extract from A004 code instead of writing new).

## Contents

| Folder / file | What it does |
|---|---|
| `age.dart`, `consent.dart`, `privacy_policy.dart`, `privacy_service.dart` | Age band, consent state and the ad settings that follow from them |
| `analytics.dart`, `events.dart` | Event names from the GIC catalogue (`gic/events.yaml` in this repo) |
| `ports.dart` | Ports an app implements or receives (ads, store, entitlement, analytics, remote config) |
| `ads/` | `AdService` (single gate for every ad), `GssAdSlot`, interstitial pacing |
| `billing/` | Remove-ads entitlement |
| `experiments/` | Ad-free holdout cohort, drawn once per install |
| `stickers/` | Shared sticker characters, catalogue, wallet and shop |
| `screens/` | Standard screens (age check, legal, purchase, unlock sheet, settings list, permission prompt) |
| `adapters/` | SDK bindings (UMP, Google Mobile Ads, Play Billing, in-app review) and no-op ports |

## Rules

- No import from any app. Apps pass data in through `ports.dart`.
- Event names come only from `gic/events.yaml`.
- No keys, ad account ids, ad unit ids, prices or internal journals in this package. The only ad
  unit ids here are Google's public test ids; each app supplies its own ids and prices at runtime.
- The legal screen expects the app to bundle `assets/brand/gss-mark-color.png` and
  `assets/brand/gss-mark-mono-white.png`.

## Use from an app

```yaml
dependencies:
  gss_core:
    git:
      url: https://github.com/coltdgss/gss-core
      path: packages/gss_core
      ref: <tag or commit>
```

```dart
import 'package:gss_core/ads/ad_service.dart';
import 'package:gss_core/ports.dart';
```

## Status

0.1.0, first extraction. `test/` holds the tests that need no app code (privacy policy, event
catalogue, sticker drawing); tests that drive Pagebloom screens stay in the A004 repo. A004 keeps using its own copy until it switches to this package.
