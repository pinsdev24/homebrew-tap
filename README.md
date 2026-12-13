# Homebrew tap for Airy

[Airy](https://github.com/pinsdev24/airy) is a free, open-source Mac cleaner that only ever moves files to the Trash.

```sh
brew install --cask pinsdev24/tap/airy
```

Airy updates itself through Sparkle, so `brew upgrade` leaves it alone unless you pass `--greedy`.

## Maintainers

Every Airy release attaches `airy.rb`, the cask for that version with the DMG's SHA-256. Copy it to `Casks/airy.rb` here once the release is published.
