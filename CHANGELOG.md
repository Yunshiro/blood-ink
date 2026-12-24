# Changelog

## Unreleased

### Added

- Editable tables: structured `Table` / `TableRow` / `TableCell` model with rich cell
  runs (`Pos.row` / `Pos.col` cell coordinates), Markdown and HTML table round-trip
  preserving cell marks/links, in-cell editing, Tab/Shift+Tab cell navigation, and
  undoable row/column edit operations on `Editor` (`insert_row_above`/`below`,
  `delete_row`, `insert_col_left`/`right`, `delete_col`).
- Table layout as an aligned column grid (`Layout.cells`, per-cell wrapped lines/runs,
  table-aware caret geometry and hit testing) with cell grid painting and rich JSON table
  export.

## 0.3.0 — 2026-12-24

### Added

- Nested lists (`Block.indent`) and task-list items (`Block.checked`) across the model,
  layout cache, Markdown/HTML adapters and `ink.ui` painting; Tab/Shift+Tab indent and
  outdent list items, Enter continues/outdents/ends lists, Cmd/Ctrl+Enter toggles tasks.
- `ink.html` package: HTML ⇄ `ink.Doc` adapter for paragraphs, headings, quotes, nested
  lists, task checkboxes, code blocks, rules, images, math and inline marks.
- Links: `Run.link`, `Editor.set_link` / `clear_link`, `Doc.link_at`, Markdown
  `[text](url)`, HTML `<a href>`, accent + underline painting and `State.link_at`.
- Inline/block math and horizontal rules, plus image blocks (placeholder rendering);
  Markdown `$x$`, `$$...$$`, `![alt](src)`, `---` and HTML equivalents.
- Rich clipboard: selection HTML, `State.paste_html`, internal rich copy/cut/paste
  preserving marks, links and block kinds; plain-text host clipboard fallback.
- Find/replace: `Doc.find_from`, `Editor.find_next`, `replace_next`, `replace_all`
  (single grouped undo step), and a simple `Doc.misspelled_words` spellcheck helper.
- Undo grouping: `Editor.begin_edit` / `end_edit` (nestable single snapshot).
- Theme and font tokens: `ink.FontFaces`, `MeasureTable.with_faces`, `Skin.from_theme`,
  `Skin.with_fonts`, `State.new_fonted`.
- UI extras: double/triple-click word/block selection, `read_only`, `placeholder`,
  `State.scroll_caret_into_view`, `State.revision`, `State.accessibility_text`.
- Fallback text measurement skips combining marks, variation selectors and emoji ZWJ
  sequences.
- `examples/` packages (`core_tour`, `md_plain`, `ui_editor`), CI workflow and tag-based
  release workflow.
- Tables across model/layout/Markdown (`| a | b |` pipes) and HTML (`<table>`), plus
  `ink.export` RTF/JSON exporters and `ink.export_tests`.
- Collaboration primitives: `SyncFrame`, `SyncHub`, `Editor.apply_sync`,
  `State.apply_sync`, and block-level `Doc.merge3`.
- Host-shaped slice cache in `MeasureTable` (`set_segment`/`segment_count`) for kerning
  and ligatures from direct host slice widths; flag-pair cluster fallback.
- UI: internal scroll viewport with wheel and drag-edge auto-scroll, native accessibility
  `View.describe`, search/replace overlay (Cmd/Ctrl+F, Tab, Enter, Esc), spellcheck
  squiggles driven by `State.spell_dictionary`.

### Changed

- `package.lock` pins the Blood `0.0.21` release tag.
- Package version bumped to `0.3.0`.

## 0.2.0

- Host text metrics, incremental `LayoutCache`, visual caret motion and IME cursor support.
- `ink.markdown` adapter and the `ink.ui` widget.

## 0.1.0

- Structured rich-text core: document model, edits, undo/redo, layout and measurement.
