# Examples

Tiny packages that use `ink`, `ink.markdown` and `ink.ui` from this repository.

| Example | Shows |
|---|---|
| `core_tour` | Headless editing: parse Markdown, toggle a mark, edit, lay out, serialize Markdown and HTML, read caret geometry |
| `md_plain` | Read Markdown from stdin and print the plain text of each block |
| `ui_editor` | Minimal `pkg/ui` window hosting `ink.ui`: draw, message routing, input handling and host text metrics |

Run them from the repository root with Blood on `PATH` (native builds need Clang 16+):

```sh
blood run core_tour.main
blood run ui_editor.main
# PowerShell
Get-Content README.md | blood run md_plain.main
# bash/macOS/Linux
blood run md_plain.main < README.md
```

Each folder is a workspace member with its own `package.blood`; dependencies point at the local packages with `.Path`.
