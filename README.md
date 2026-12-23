# blood-ink

A structured rich-text editing toolkit for [Blood](https://github.com/anomalyco/blood) `0.0.19`,
released as a plain Git repository (no central registry).

```text
pkg/ink/            ink          pure core: document model, edits, undo/redo, layout
pkg/ink/markdown/   ink.markdown Markdown <-> Document adapter
pkg/ink/ui/         ink.ui       native pkg/ui widget and input binding
```

- **`ink`** has `caps: []` and no FFI. It depends only on the pure `ui.tokens` package
  (`.Blood`, pinned to the compiler's release tag) for `layout_rich` and text measurement.
- **`ink.ui`** paints through `ui.View.paint_rect` / `ui.View.paint_text`, handles
  `ui.View.on_input`, and talks to `ui.WindowHost` for the clipboard. It has no dependency on
  any application shell, theme or storage layer.
- **`ink.markdown`** converts between Markdown and `ink.Doc`. Markdown is an
  adapter, not the document model.

## Status: `v0.1.0` (MVP)

Working today:

- Block model: paragraph, heading, quote, bullet list, numbered list, code block.
- Inline marks: bold, italic, underline, strike, inline code. Marks can span blocks;
  selection and edits split runs as needed.
- Edits: insert (including multi-line paste), delete selection, backspace/forward delete
  across blocks, newline splits blocks, UTF-8 scalar-boundary caret steps.
- Undo/redo with a configurable snapshot limit, caret motions by scalar/word/block,
  shift selection, select all, plain-text cut/copy/paste.
- Layout via `ui.tokens.rich_text.layout_rich`: wrapping, block spacing, list/quote
  indentation, deterministic `ScalarMeasurer` for headless layout and rough UI bounds,
  hit testing and caret geometry.
- `ink.markdown`: paragraphs, ATX headings, quotes, bullet/numbered lists, fenced code,
  bold/italic/bold+italic/strike/code inline marks, backslash escapes; round-trips cleanly.
- `ink.ui`: headless-tested editor widget with selection highlight, caret, list markers,
  quote bars, code backgrounds, underline/strike decorations, IME preedit display, pointer
  click/drag selection, keyboard shortcuts (⌘/Ctrl+A/B/I/U/C/X/V/Z/Shift+Z/Y, arrows with
  Shift/Option/Cmd, Home/End, Backspace/Delete, Enter, Tab, Escape), and IME composition events.

Not implemented yet (known gaps):

- Tables, images, links, horizontal rules, task lists, math atoms; lists are flat.
- Rich clipboard (HTML / fragment copy and paste); clipboard is plain text only.
- Accurate glyph metrics in the `ui` widget: painting and hit testing use the scalar-width
  measurer, so caret and selection positions can be slightly off with proportional or
  monospace fonts. `layout_with` accepts any `ui.tokens.RichMeasurer` for a real measurer.
- Italic is not visually slanted in the widget (the `ui.PaintText` face has no italic slot).
- Double/triple-click word/line selection, auto-scroll while dragging, internal scrolling
  (the host wraps the widget in `ui.View.scroll`), and accessibility descriptions.
- Multi-pane shared documents, collaboration, find/replace, spellcheck.
- Markdown adapter drops underline marks and ignores nested lists/tables by design.

## Using it in a project

Publish this repository to Git and tag a release (see below). Then either add packages with
the CLI:

```sh
blood pkg add github:Yunshiro/blood-ink@v0.1.0 --path pkg/ink
blood pkg add github:Yunshiro/blood-ink@v0.1.0 --path pkg/ink/markdown --name ink.markdown
blood pkg add github:Yunshiro/blood-ink@v0.1.0 --path pkg/ink/ui --name ink.ui
blood pkg lock
```

Nested packages need `--name` because the folder basename differs from the package name.
For a non-GitHub host use the full `https://...` URL with `--tag v0.1.0` (`@ref` shorthand is
only for `github:owner/repo@ref`).

or write the manifest entries yourself (the grant is what the UI package needs to reach `ui`):

```blood
Package {
    name: "notes"
    entry: "notes.main"
    deps: [
        Dep { name: "ink", source: .Git { url: "https://github.com/Yunshiro/blood-ink.git", tag: "v0.1.0", path: "pkg/ink" } }
        Dep { name: "ink.markdown", source: .Git { url: "https://github.com/Yunshiro/blood-ink.git", tag: "v0.1.0", path: "pkg/ink/markdown" } }
        Dep { name: "ink.ui", source: .Git { url: "https://github.com/Yunshiro/blood-ink.git", tag: "v0.1.0", path: "pkg/ink/ui" } }
    ]
    grants: [
        Grant { via: ["ink.ui", "ui"], allow_ffi: true, allow_callbacks: ["blood_ui_live_relayout_cb"] }
    ]
}
```

`ink.ui` itself declares the `ui` `.Blood` dependency with `allow_ffi` and
`allow_callbacks: ["blood_ui_live_relayout_cb"]`. Because `ui`'s C code is transitive for the
app, the CLI asks for the `Grant` above (usually it prints the exact line to paste into your
manifest or workspace file during `blood pkg add`). Apps still build with Clang 16+ as any
`pkg/ui` app does. The `ink` and `ink.markdown` packages alone need no grant.

### Core without a window

```blood
let ed = ink.Editor.new_doc(ink.markdown.parse("# Notes\n\nHello **world**"))
let _ = ed.move_caret(.End, false)
let _ = ed.toggle_mark(.Bold)

let md = ink.markdown.serialize(ed.doc)
let layout = ink.layout_doc(ed.doc, 720i64 * 64i64, ink.LayoutOptions.default())
let caret = ink.caret_box(layout, ed.doc, ed.caret)
```

Units in `ink.LayoutOptions` and layout results are `Pt64` raw units (1/64 point).

### In a `pkg/ui` window

The host owns a `ink.ui.State`, draws it each frame with `ink.ui.view`, and forwards
the emitted `Event` messages back into `ink.ui.apply` from its update function
(`apply_editing` is the clipboard-free variant, useful in headless tests).

```blood
enum Msg {
    Ed { ev: ink.ui.Event }
}

fn to_msg(e: ink.ui.Event) -> Msg {
    .Ed { ev: e.clone() }
}

fn draw(app: App, mut v: ui.View<Msg>) {
    // width_raw must match the node width in points * 64
    ink.ui.view(mut v, "editor", app.ed, ink.ui.Skin.dark(), 720i64 * 64i64, to_msg)
}

fn on(mut app: App, move msg: Msg, move cmds: ui.Cmds<Msg>) -> ui.Cmds<Msg> needs { ui.WindowHost } {
    match msg {
        .Ed { ev } => { let _ = ink.ui.apply(mut app.ed, move ev, app.host_handle); }
    }
    move cmds
}
```

Put the `view` call inside `v.scroll` for long documents; the widget sizes itself to the
laid-out height and paints into its own node. See `pkg/ink/ui/editor_tests.blood` for a
complete headless example that paints a rich document and drives input.

## Develop

Requirements: Blood `0.0.19` on `$PATH`, Clang 16+ for `pkg/ui` native builds.

```sh
blood check
blood test
blood lint pkg/ink pkg/ink/markdown pkg/ink/ui
```

`package.lock` pins `ui` and `ui.tokens` to the Blood release matching the compiler tag.

## Release (Git, no registry)

```sh
git tag -a v0.1.0 -m "blood-ink v0.1.0"
git remote add origin git@github.com:OWNER/blood-ink.git
git push -u origin HEAD
git push origin v0.1.0
```

Consumers then pin `v0.1.0` (or a 40-hex commit SHA) as above. Future versions: bump the
`version:` field in the three `package.blood` manifests, tag, and push.
