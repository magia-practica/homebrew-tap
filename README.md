# magia-practica/tap

Homebrew formulae for Magia Practica tools.

## nodiMargo

```sh
brew install magia-practica/tap/nodimargo
```

Upgrade with `brew upgrade nodimargo`.

nodiMargo is commercial software. See the
[release repository](https://github.com/magia-practica/nodiMargo) for
licensing and documentation.

## Shade

```sh
brew install --cask magia-practica/tap/shade
```

Shade updates itself, so there's no need for `brew upgrade`. Remove it with
`brew uninstall --cask shade`.

Shade is commercial software: free for 14 days, then $5 once. See
[magia-practica.github.io/shade](https://magia-practica.github.io/shade/) for
details and the [public repository](https://github.com/magia-practica/shade)
for releases and support.

## Timber

```sh
brew install --cask magia-practica/tap/timber
```

Upgrade with `brew upgrade --cask timber`. Remove it with
`brew uninstall --cask timber`.

Timber is commercial software: your first 10 timers are free, then a one-time
license. See [magia-practica.github.io/timber](https://magia-practica.github.io/timber/)
for details and the [public repository](https://github.com/magia-practica/timber)
for releases and support.

## Nag

```sh
brew install --cask magia-practica/tap/nag
```

Upgrade with `brew upgrade --cask nag`. Remove it with
`brew uninstall --cask nag`.

Nag is free. See [magia-practica.github.io/nag](https://magia-practica.github.io/nag/)
for details and the [public repository](https://github.com/magia-practica/nag)
for releases and support.

## Roll Call

```sh
brew trust magia-practica/tap
brew install --cask magia-practica/tap/roll-call
```

Homebrew asks you to trust a tap before installing from it; the first line
does that. On a Homebrew older than 7, which has no `brew trust`, run only the
second line.

Upgrade with `brew upgrade --cask roll-call`. Remove it with
`brew uninstall --cask roll-call`, or add `--zap` to remove your saved names
and notes too.

Roll Call is free. It used to live in its own tap, `magia-practica/rollcall`;
`brew update` moves an installed copy here. See
[magia-practica.github.io/rollcall](https://magia-practica.github.io/rollcall/)
for details and the [public repository](https://github.com/magia-practica/rollcall)
for releases.
