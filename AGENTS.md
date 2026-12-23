# AGENTS

This is a Blood library workspace (`package.blood` + `.blood` files).
Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, and
`blood guide list` for all topics.

- Workspace: `ink` (pure core), `ink.markdown` (adapter), `ink.ui` (pkg/ui widget).
- Verify with `blood check`, `blood test` and
  `blood lint pkg/ink pkg/ink/markdown pkg/ink/ui`.
- Core stays `caps: []`, zero FFI. `ink` may depend only on pure `.Blood` packages
  (`ui.tokens` today). Keep `ink.ui` as the only place that touches `ui` services.
- `LayoutCache` reuses per-block geometry by content hash; call `reset()` when the
  measurement source changes (for example after `MeasureTable` gains host entries).
- `ink.ui.State` caches layout and a `MeasureTable`; any document edit bumps `Editor.rev`
  and must relayout. Visual arrows and pointer hit testing read the cached layout/table.
- `blood run main.blood` (single-file mode) does not resolve `deps`; use package entries or tests.
- `package.lock` is committed; run `blood pkg lock` after changing package manifests.
