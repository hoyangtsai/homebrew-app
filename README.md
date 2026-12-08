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
| [awaylock](https://github.com/hoyangtsai/awaylock) | Menu bar app that locks your Mac when your phone or watch walks away | Apple silicon, macOS 13 Ventura or later |
| [Setpiece](https://github.com/hoyangtsai/Setpiece) | Menu bar app that saves and restores window layouts as scenes | Apple silicon, macOS 15 Sequoia or later |

awaylock is not notarized by Apple yet, so macOS blocks it the first time it opens.
Open it once, then click **Open Anyway** in System Settings › Privacy & Security, or run:

```sh
xattr -dr com.apple.quarantine /Applications/awaylock.app
```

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
