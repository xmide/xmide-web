#!/bin/sh
# Builds the grammar of a language, <language>/grammar.wasm, as `tree-sitter build --wasm`
# would make it.
#
#   ./build.sh <language> [the folder of the sources of its grammar]
#
# The grammars are published on crates.io, all under the MIT licence (<language>/LICENSE).
# The files here were built from these, unchanged:
#
#   html  tree-sitter-html 0.23.2  SHA-256 of the crate:
#         261b708e5d92061ede329babaaa427b819329a9d427a1d710abb0f67bbef63ee
#   css   tree-sitter-css 0.25.0
#         a5cbc5e18f29a2c6d6435891f42569525cf95435a3e01c2f1947abcde178686f
#
# `cargo info <crate>@<version>` puts the sources in cargo's registry, where they are looked
# for if no folder is given.
#
# It needs a clang that knows the wasm32 target (Apple's does) and the rust-lld that comes
# with Rust, called as the linker for WebAssembly, wasm-ld. The headers in include/ declare
# the few functions of the C library the grammars use, which the IDE gives them when they run.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
language=${1:-}
case $language in
html) crate=tree-sitter-html-0.23.2 ;;
css) crate=tree-sitter-css-0.25.0 ;;
*)
    echo "usage: build.sh html|css [the folder of the sources of its grammar]" >&2
    exit 2
    ;;
esac
source=${2:-$(echo "${CARGO_HOME:-$HOME/.cargo}"/registry/src/*/"$crate")}/src
tools=$(mktemp -d)
trap 'rm -rf "$tools"' EXIT
host=$(rustc -vV | sed -n 's/^host: //p')
sysroot=$(rustc --print sysroot)
# The linker may need the LLVM library of Rust, which it does not find by itself.
cat >"$tools/wasm-ld" <<END
#!/bin/sh
export DYLD_LIBRARY_PATH="$sysroot/lib" LD_LIBRARY_PATH="$sysroot/lib"
exec "$sysroot/lib/rustlib/$host/bin/rust-lld" -flavor wasm "\$@"
END
chmod +x "$tools/wasm-ld"
# Not every grammar has a scanner of its own.
set -- "$source/parser.c"
if [ -f "$source/scanner.c" ]; then set -- "$@" "$source/scanner.c"; fi
PATH="$tools:$PATH" clang --target=wasm32-unknown-unknown -ffreestanding -nostdlib \
    -fPIC -shared -Os -fvisibility=hidden -fno-exceptions \
    -I "$here/include" -I "$source" \
    -Wl,--export="tree_sitter_$language" -Wl,--allow-undefined -Wl,--no-entry \
    -o "$here/$language/grammar.wasm" "$@"
