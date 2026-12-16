#!/usr/bin/env bash
# Builds the ChatGPT plugin ZIP: this folder's plugin.json + mcp.json, plus the license, skills and logo
# of the Claude plugin, so both stores ship the same skills. Usage: bash chatgpt/build-zip.sh <out.zip>
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"; src="$here/../plugins/velnai"; out="${1:?give the output .zip path}"
stage="$(mktemp -d)"; trap 'rm -rf "$stage"' EXIT
cp "$here/plugin.json" "$here/mcp.json" "$here/README.md" "$src/LICENSE" "$stage/"
cp -r "$src/skills" "$stage/skills"
mkdir "$stage/assets"; cp "$src/.claude-plugin/icon.png" "$stage/assets/icon.png"; cp "$src/.claude-plugin/icon.png" "$stage/assets/logo.png"
rm -f "$out"
# shortcut: Windows' own tar writes the ZIP (Git Bash's tar cannot); on macOS or Linux use: (cd "$stage" && zip -r "$out" .)
(cd "$stage" && /c/Windows/System32/tar.exe -a -cf "$(cygpath -w "$out")" *)
echo "built $out"
