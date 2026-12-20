# gss-core: rules for AI sessions

- Shared core for every G-SS Labs app. Read `README.md` for the folder map.
- `gic/` holds the GSS Integration Contract (GIC v1). Any change under `gic/` is a contract change: one PR, Owner approval, and a version bump in `gic/README.md`.
- `tools/gic_check.py` is a copy from the gss-joryu-brain skill. Do not edit it here. Propose the change to the skill, then copy the new version in.
- `packages/gss_core/` is the Flutter package for ads, consent, analytics and age handling. Apps use it and never re-implement these parts.
- Check before a PR: `python3 tools/gic_check.py gic/gss-app.template.yaml gic/events.yaml`. The template reports one expected major finding (placeholder `name`). The `gic-check` workflow runs the same check on every PR.
- No secrets, keys or account identifiers in this repo. Internal journals and history never ship inside an app build.
- AI never merges, publishes, deletes, changes accounts or spends money. Open a draft PR. The Owner approves those actions.

## Coding discipline

Source: gss-joryu-brain, references/17 §3. These rules apply to every AI session in this repo.

- Every changed line traces back to the task, issue or acceptance criterion you are working on. Nothing else goes in the diff.
- Do not reformat, rename, refactor or reword comments outside that scope, even where you would write it differently. Match the style already in the file.
- If you find unrelated dead code or a bug, write it in the PR description. Do not fix or delete it in the same PR.
- Clean up only what your own change left unused: imports, variables, functions.
- Add no feature, setting, parameter or abstraction that the task does not ask for. Prefer the shortest code a reviewer can read in one pass.
- Write your assumptions in the PR description and go on with the most likely reading. If the spec is wrong or missing, raise it as a change request or a question. Never let the code silently drift from the spec.
- Done means verified: name the test or check that proves the change, and run it before you report the task as done.
