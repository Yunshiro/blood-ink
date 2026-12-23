# AGENTS

This is a Blood library workspace (`package.blood` + `.blood` files).
Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, and
`blood guide list` for all topics.

- Workspace: `ink` (pure core), `ink.markdown` (adapter), `ink.ui` (pkg/ui widget).
- Verify with `blood check`, `blood test` and
  `blood lint pkg/ink pkg/ink/markdown pkg/ink/ui`.
- Core stays `caps: []`, zero FFI. `ink` may depend only on pure `.Blood` packages
  (`ui.tokens` today). Keep `ink.ui` as the only place that touches `ui` services.
- `blood run main.blood` (single-file mode) does not resolve `deps`; use package entries or tests.
- `package.lock` is committed; run `blood pkg lock` after changing package manifests.
