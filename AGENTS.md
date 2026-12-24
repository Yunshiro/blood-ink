# AGENTS

This is a Blood library workspace (`package.blood` + `.blood` files) for a structured
rich-text editing toolkit. Run `blood guide` for syntax/laws, `blood guide std` for typed
stdlib signatures, and `blood guide list` for all topics.

## Layout

- `pkg/ink/` — `ink` pure core: document model, edits, layout cache, measurement, sync/merge
- `pkg/ink/markdown/` — `ink.markdown` Markdown <-> `ink.Doc` adapter
- `pkg/ink/html/` — `ink.html` HTML <-> `ink.Doc` adapter
- `pkg/ink/export/` — `ink.export.rtf` / `ink.export.json` exporters
- `pkg/ink/ui/` — `ink.ui` native `pkg/ui` widget, input binding and IME helper
- `examples/` — small runnable packages (`core_tour`, `md_plain`, `ui_editor`)
- `scripts/check.sh` — unified local/CI check
- `.github/workflows/` — `ci.yml` (PR/main) and `release.yml` (tag `v*`)

## Commands

Requirements: Blood (`0.0.21`; CI installs it with
`curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh && sh install.sh`)
and Clang 16+ for native tests and `pkg/ui` builds. `package.lock` pins `ui` and
`ui.tokens`; Blood resolves locked deps into `.blood/` (`blood pkg fetch` forces it).

```sh
sh scripts/check.sh          # full check: blood check + lint + test (run in Git Bash on Windows)
blood check                  # typecheck & ownership
blood lint pkg/ink pkg/ink/markdown pkg/ink/html pkg/ink/export pkg/ink/ui
blood test                   # all tests (native; requires Clang 16+)
blood test -k TEXT           # single test by name
blood test --engine vm       # no-Clang fallback; 2 ink.ui_tests host-effect tests are refused
blood run core_tour.main     # run an example from the repo root
```

- There is no formatter in Blood `0.0.21`; `check.sh` does not run a format check.
- There is no separate build step for these libraries (`blood check` compiles types);
  native binaries come from `blood test` / `blood build examples/...`.
- `blood run main.blood` (single-file mode) does not resolve `deps`; use package entries or tests.

## Conventions and non-goals

- Core stays `caps: []`, zero FFI. `ink` may depend only on pure `.Blood` packages
  (`ui.tokens` today). Keep `ink.ui` as the only place that touches `ui` services.
- `LayoutCache` reuses per-block geometry by content hash; call `reset()` when the
  measurement source changes (for example after `MeasureTable` gains host entries).
- `ink.ui.State` caches layout and a `MeasureTable`; any document edit bumps `Editor.rev`
  and must relayout. Visual arrows and pointer hit testing read the cached layout/table.
- `package.lock` is committed; run `blood pkg lock` after changing package manifests.
- No new dependencies or tooling frameworks without a clear need. Do not rewrite unrelated
  files. Markdown/HTML adapters are not full parsers/sanitizers; collaboration is a
  revisioned frame hub plus block merge, not a full CRDT/OT; image/math blocks are
  placeholders (see README "Not implemented yet").
- Repository docs and code comments are in English.

## Lightweight workflow

One need = one Issue = one short branch = one PR = one release note.

- Start from a task Issue (`.github/ISSUE_TEMPLATE/task.yml`) with acceptance criteria and
  non-goals. Keep PRs ideally under ~400 changed lines; split work over ~2 days.
- Fix a bug by writing a failing regression test first.
- No drive-by refactors; file a separate Issue for new ideas.
- When a review comment repeats, encode it in `REVIEW.md`, a lint rule, or a test.
- `main` stays releasable; every change must be reversible. Code changes become user-visible
  notes in `CHANGELOG.md`, and releases are tags `v*` consumed through GitHub Releases.
- AI review (`.github` + `REVIEW.md`) is only a first pass; it never counts as human approval.
- High-risk changes get a fresh-context adversarial review, a pre-release, and a confirmed
  rollback before final release. Do not configure "require 1 approval" branch protection on
  a solo-maintainer repo (GitHub rejects self-approval); add required reviewers only when
  a second maintainer exists. External contributor PRs always get a human review.

## Risk levels

| Risk | Examples | Merge gate (solo maintainer) |
|---|---|---|
| Low | Docs, comments, tests, examples, behavior-preserving cleanup | CI passes |
| Medium | Normal features, bug fixes, small dependency updates | CI passes + AI first-pass review + self-review of the diff |
| High | `.github/workflows/**`, release/tag flow, `workspace.blood` / `package.lock` / `**/package.blood`, FFI/callback grants, core public API (`pkg/ink/model.blood`, `pkg/ink/editor.blood`, `pkg/ink/ui/editor.blood`), serialized formats (`pkg/ink/markdown/markdown.blood`, `pkg/ink/html/html.blood`, `pkg/ink/export/export.blood`) | Above + fresh-context adversarial review + pre-release + confirmed rollback |

Security vulnerabilities are never handled in a public Issue; use the private channel in
`SECURITY.md` (if absent, contact the maintainer privately).

## Done

A task is not done without verification evidence:

- Added or updated tests for behavior changes (bug fixes include the failing regression test).
- `sh scripts/check.sh` result reported (pass, or exact failure and why it is environmental).
- Commands/output or screenshots attached in the PR; scope matches the Issue and no
  unrelated files changed.
- For releases: `CHANGELOG.md` updated, `package.blood` versions bumped, `blood pkg lock`
  run if manifests changed, tag pushed.
