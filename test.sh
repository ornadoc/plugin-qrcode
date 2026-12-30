#!/usr/bin/env bash
# Self-test: builds a page with the qrcode plugin and checks the output.
# With Chrome (or $ORNA_CHROME), it also checks the drawn codes.
#   ORNA=/path/to/orna (default: orna on PATH)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
orna="${ORNA:-orna}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export ORNA_PLUGINS="$tmp/plugins"
"$orna" plugin add "$here" >/dev/null

long=$(printf 'x%.0s' $(seq 3000))
printf 'Scan :qr[https://acme.test/a_b?x=1&y=*2*] or :qr[<b>]{width:80px}\n\n```qr title:"Wi-Fi"\nWIFI:T:WPA;S:Café;P:a"b;;\n```\n\n```qr\n%s\n```\n' "$long" >"$tmp/a.orna"
printf 'No codes\n' >"$tmp/b.orna"
"$orna" build "$tmp/a.orna" -o "$tmp/a.html" >/dev/null
"$orna" build "$tmp/b.orna" -o "$tmp/b.html" >/dev/null

fail=0
expect() { grep -qF -- "$2" "$tmp/$1" || { echo "FAIL $1: missing $2" >&2; fail=1; }; }
reject() { ! grep -qF -- "$2" "$tmp/$1" || { echo "FAIL $1: has $2" >&2; fail=1; }; }
expect a.html '<span class="qr" data-label="https://acme.test/a_b?x=1&amp;y=*2*"></span>'
expect a.html '<span class="qr" data-label="&lt;b&gt;" style="width:80px"></span>'
expect a.html '<div class="orna-title">Wi-Fi</div><pre>WIFI:T:WPA;S:Café;P:a&#34;b;;'
expect a.html 'Kazuhiko Arase'
reject b.html 'Kazuhiko Arase'

chrome="${ORNA_CHROME:-$(command -v google-chrome chromium chrome-headless-shell | head -n 1 || true)}"
if [[ -n "$chrome" ]]; then
  "$chrome" --headless --no-sandbox --disable-gpu --user-data-dir="$tmp/chrome" --dump-dom "file://$tmp/a.html" >"$tmp/dom.html" 2>/dev/null
  expect dom.html 'aria-label="QR code: https://acme.test/a_b?x=1&amp;y=*2*"'
  expect dom.html 'aria-label="QR code: WIFI:T:WPA;S:Café;P:a&quot;b;;"'
  expect dom.html '<span class="qr-bad">This text is too long for a QR code.</span>'
  # "https://acme.test/a_b?x=1&y=*2*" is 31 bytes: a version 3 code of 29 modules, plus the margins.
  expect dom.html 'viewBox="0 0 37 37"'
  [[ $(grep -o '<svg viewBox' "$tmp/dom.html" | wc -l) -eq 3 ]] || { echo "FAIL not 3 codes drawn" >&2; fail=1; }
else
  echo "no Chrome: the drawn codes were not tested" >&2
fi

((fail == 0)) && echo "ok qrcode"
exit "$fail"
