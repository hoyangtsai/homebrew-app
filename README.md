# hoyangtsai/tap

Homebrew casks for my macOS apps.

## Install

Add the tap once:

```sh
brew tap hoyangtsai/tap
```

Then install an app:

```sh
brew install --cask awaylock
brew install --cask setpiece
```

Or install without tapping first:

```sh
brew install --cask hoyangtsai/tap/awaylock
brew install --cask hoyangtsai/tap/setpiece
```

## Apps

| App | Description | Requires |
| --- | --- | --- |
| [Awaylock](https://github.com/hoyangtsai/Awaylock) | Menu bar app that locks your Mac when your phone or watch walks away | Apple silicon, macOS 13 Ventura or later |
| [Setpiece](https://github.com/hoyangtsai/Setpiece) | Menu bar app that saves and restores window layouts as scenes | Apple silicon, macOS 15 Sequoia or later |

Awaylock is not notarized by Apple. Its cask removes the macOS quarantine flag after
installing, so it opens without the "Apple could not verify" prompt.

## Moving from hoyangtsai/app

This tap used to be called `hoyangtsai/app`. If you tapped it under that name, switch to the new one:

```sh
brew untap hoyangtsai/app
brew tap hoyangtsai/tap
```

If an app you installed from `hoyangtsai/app` blocks the untap, reinstall it from the new tap first:

```sh
brew uninstall --cask awaylock && brew install --cask hoyangtsai/tap/awaylock
```
