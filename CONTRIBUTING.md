# Contributing

Thanks for helping improve `blood-ink`.

- For a new feature or any large change, open an Issue first to agree on scope. Keep one PR to one thing; do not mix in unrelated refactors (file a separate Issue instead).
- Bug fixes should include a failing regression test first.
- Before opening a PR, run the full check and attach its output as evidence:

  ```sh
  sh scripts/check.sh
  ```

  On Windows, run this from Git Bash. It requires Blood and Clang 16+ on `PATH`.
- In the PR description, state the risk level and how to roll back (revert the PR, disable the feature, or re-release the previous version).
- AI-generated code is welcome, but the person submitting it must understand it and is responsible for it. AI review does not replace human review.
- Security vulnerabilities: do not open a public Issue. Report them privately to the maintainer (see `SECURITY.md` if present).
- External contributor PRs are reviewed by the maintainer before merge; passing CI or AI approval alone is not approval.
- Blood CLI 0.0.21 has no formatter, so `scripts/check.sh` runs `blood check`, `blood lint`, and `blood test`.
