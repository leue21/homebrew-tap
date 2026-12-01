# homebrew-tap

Homebrew formulae and casks for [leue21](https://github.com/leue21)'s tools.

```sh
brew install leue21/tap/morse
```

## Formulae

- **[morse](https://github.com/leue21/morse)** — send a notification to Telegram
  from the command line. One message, one exit; the caller decides when there is
  something worth saying.

- **[bluevia](https://github.com/leue21/bluevia)** — Bluetooth headphone and earbud CLI.

## Casks

- **[BlueBud](https://github.com/leue21/bluevia/tree/main/apps/macos)** — headphone battery and noise controls in the macOS menu bar (Apple Silicon, macOS 14+).

```sh
brew install leue21/tap/bluevia
brew install --cask leue21/tap/bluebud
```

BlueBud is ad hoc signed and not notarized. macOS may require manual first-launch approval in Privacy & Security, and Bluetooth permission may need to be granted again after updates.

Bluevia formula and BlueBud cask updates are generated automatically from published release checksums by the Bluevia release workflow.

## Updating a formula

Point `url` at the new tag, replace `sha256` with what the tarball hashes to,
and push:

```sh
curl -sL https://github.com/leue21/morse/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
```
