<p><a href="https://ornadoc.com"><img src="https://ornadoc.com/logo.svg" alt="Ornadoc" height="40"></a></p>

# qrcode

An [Ornadoc](https://ornadoc.com) plugin that draws QR codes from `:qr[text]`, for posters, slides, invoices and tickets. It works offline and in PDFs.

````markdown
Scan to sign up: :qr[https://example.com/join]

```qr title:"Guest Wi-Fi"
WIFI:T:WPA;S:Guests;P:welcome-2026;;
```
````

## Installation

You need the `orna` CLI, see [installing Ornadoc](https://github.com/ornadoc/ornadoc#install). Then:

```sh
orna plugin add https://github.com/ornadoc/plugin-qrcode   # or a local folder: orna plugin add ./plugin-qrcode
orna plugin list   # qrcode should be listed
```

`orna plugin add` copies the plugin into your plugins folder:

| System | Folder |
|--------|--------|
| Linux | `~/.config/orna/plugins/qrcode` |
| macOS | `~/Library/Application Support/orna/plugins/qrcode` |
| Windows | `%AppData%\orna\plugins\qrcode` |

Set `ORNA_PLUGINS=/path/to/folder` to use another folder, for example one in your project so CI uses the same plugins. Update with `orna plugin update qrcode`, remove with `orna plugin remove qrcode`.

## Usage

| Write | For |
|-------|-----|
| `:qr[text]` | A link or a short text, anywhere in a line. The text cannot contain `]` |
| ```` ```qr ```` | Longer text or several lines, such as a contact card. `title:"..."` adds a title above it |

Codes are 160px wide. Set another size, or any other [property](https://ornadoc.com/docs/properties/), in braces or after the name:

````markdown
:qr[https://example.com]{width:80px}

```qr width:240px
https://example.com/a/long/address
```
````

- A code is always black on white, so it can be scanned in dark themes too.
- The more text, the finer the pattern: keep links short, or make the code bigger. A code holds up to 2,331 bytes; for longer text the page says so instead.
- The codes are drawn by a script in the page, so a reader without JavaScript does not see them. Print and PDF export are fine.
- In an editable PowerPoint export (`-editable`) there are no codes. The normal export has them.

## Documentation

- [qrcode plugin page](https://ornadoc.com/plugins/qrcode/)
- [All Ornadoc plugins](https://ornadoc.com/plugins/) and [how to write your own](https://ornadoc.com/dev/plugins/)

## Development

The self-test installs the plugin in a temporary folder and builds a page. If it finds Chrome, or the one in `ORNA_CHROME`, it also checks the drawn codes. It uses `orna` from your `PATH`, or the one in `ORNA`:

```sh
ORNA=/path/to/orna ./test.sh
```

## Security

Please report vulnerabilities privately through [GitHub's private vulnerability reporting](https://github.com/ornadoc/ornadoc/security/advisories/new), not in a public issue.

## License

MIT - see [LICENSE](LICENSE).

It includes [qrcode-generator](https://github.com/kazuhikoarase/qrcode-generator) 2.0.4 by Kazuhiko Arase, also MIT - see [qrcode.LICENSE](qrcode.LICENSE). QR Code is a registered trademark of DENSO WAVE INCORPORATED.
