# Review focus

- Only report issues that affect behavior, data, API compatibility, security, or correctness of docs/examples.
- Do not report formatting, naming, style, dead code, or anything already covered by linters (`blood lint`).
- Every finding must include: `file:line`, a concrete failure scenario (preferably a failing test), and whether it is pre-existing.
- At most 2 nits. Skip generated files (`.blood/`), lockfiles (`package.lock`), and build output; only flag a lockfile if it is stale relative to `**/package.blood` or `workspace.blood`.
- High-risk paths:
  - `.github/workflows/**` (CI and tag-triggered release)
  - `workspace.blood`, `package.lock`, `pkg/**/package.blood` (workspace, dependency pins, FFI/callback grants)
  - `pkg/ink/model.blood`, `pkg/ink/editor.blood`, `pkg/ink/ui/editor.blood` (public document/editor/widget API)
  - `pkg/ink/markdown/markdown.blood`, `pkg/ink/html/html.blood`, `pkg/ink/export/export.blood` (serialized formats and round-trip compatibility)
- End with a summary counting findings by severity. If none, write: "No issues".
