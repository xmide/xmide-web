# xmide-web

The plugin of xmide for web pages. With it, their files are coloured:

- HTML: `*.html`, `*.htm` and `*.xhtml`, with the CSS in `<style>` coloured as CSS files are.
  The text between the tags has no colour.
- CSS: `*.css`.

What is in `<script>` is for the plugins of other languages. JavaScript is coloured if a
plugin for it is installed, and data (`type="application/ld+json"`) if one for JSON is, as
[xmide-data](https://github.com/xmide/xmide-data). Without them it is plain, and nothing else
changes.

**Toggle Line Comment** (cmd-/) and **Toggle Block Comment** (shift-alt-a) comment out and back
in, as `<!-- -->` in HTML and `/* */` in CSS. What is in `<style>` and `<script>` is commented
as HTML too, which is wrong there: write those by hand.

It has no code: it is a manifest, and for each language a
[tree-sitter](https://tree-sitter.github.io) grammar and the query that says what to colour,
all in this folder and ready to use. Nothing has to be built.

## Install

In xmide, run **Plugins: Install from Folder...** from the command palette and choose this
folder. After a change, install it again.

While working on it, xmide can load the plugin from here instead. From `ide/`, this takes
every plugin whose repository is beside it, and **Plugins: Reload Plugins** takes a change:

```sh
XMIDE_PLUGINS_DIR=.. cargo run
```

## What is in it

- `xmide-plugin.toml`: the manifest.
- A folder for each language, `html` and `css`:
  - `grammar.wasm`: the grammar, the same file for every machine;
  - `highlights.scm`: what to colour, and as what;
  - `injections.scm`, only for HTML: which pieces are in another language;
  - `LICENSE`: the licence of the grammar, and of the queries it comes with.
- `build.sh`: builds a grammar again, for another version of it. It says what it needs.

## The grammars

Both are published on crates.io and used unchanged, under the MIT licence. The queries here
are based on those that come with them.

- HTML: [tree-sitter-html](https://github.com/tree-sitter/tree-sitter-html) 0.23.2.
- CSS: [tree-sitter-css](https://github.com/tree-sitter/tree-sitter-css) 0.25.0.
