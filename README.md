# SCANOSS Homebrew tap

Install the Earnie CLI on macOS and Linux, or SCANOSS Code Compare on macOS.

## Install

```sh
brew install scanoss/dist/earnie
earnie --no-update-check version

# macOS desktop app and scanoss-cc command
brew install --cask scanoss/dist/scanoss-code-compare
```

You can also add the tap once and use shorter package names.

```sh
brew tap scanoss/dist
brew install earnie
```

## Use

Verify SCANOSS Code Compare and open it from the command line:

```sh
scanoss-cc --version
scanoss-cc
```

The cask also installs **SCANOSS Code Compare** in the macOS Applications
folder. Running `scanoss-cc` without arguments uses the current directory as
the scan root.

## Available packages

| Package | Kind | Installed command or app | Upstream status |
| --- | --- | --- | --- |
| [`earnie`](https://github.com/scanoss/earnie-cli) | Formula | `earnie` | macOS and Linux on Intel and ARM64 |
| [`scanoss-code-compare`](https://github.com/scanoss/scanoss.cc) | macOS cask | `scanoss-cc`, SCANOSS Code Compare.app | macOS |
| [`scanner.c`](Formula/scanner.c.rb) | Legacy formula | `scanner` | Disabled while the source archive is unavailable |
| [`quickscan-lite`](Formula/quickscan-lite.rb) | Legacy formula | `quickscan-lite-macoss` | Disabled while the source archive is unavailable |

## Update

For a package that was installed previously, refresh Homebrew metadata and
check its status:

```sh
brew update
brew outdated
```

Upgrade a package by name, for example `brew upgrade scanoss/dist/earnie`.

## Uninstall

```sh
brew uninstall earnie
brew uninstall --cask scanoss-code-compare
brew uninstall scanner.c
brew uninstall quickscan-lite
```

For SCANOSS Code Compare, add `--zap` to remove the application's managed
preferences and saved state:

```sh
brew uninstall --cask --zap scanoss-code-compare
```

After uninstalling all packages from this tap, remove the tap if it is no
longer needed:

```sh
brew untap scanoss/dist
```

## Troubleshooting

### Homebrew cannot find a package

Refresh Homebrew and confirm that the tap is installed:

```sh
brew update
brew tap | grep '^scanoss/dist$'
```

If the tap is missing, run `brew tap scanoss/dist` and retry the installation.

### A package is already installed but not current

```sh
brew outdated
brew upgrade <package>
```

Use an exact package name from the table above.

### Homebrew reports a disabled formula

The `scanner.c` and `quickscan-lite` definitions remain in this tap, but their
configured upstream GitHub archives currently return `404` to unauthenticated
downloads. Both formulae are disabled until public source archives can be verified again.

### Homebrew reports an environment problem

Run `brew doctor` and follow Homebrew's diagnostics. General installation and
command documentation is available at [docs.brew.sh](https://docs.brew.sh/).

## Maintainer guide

Package definitions live in:

- `Casks/` for macOS applications;
- `Formula/` for command-line formulae.

Pull requests run Homebrew's syntax and package checks on macOS and Linux. To
run the same static tap check locally with Homebrew installed:

```sh
brew test-bot --only-tap-syntax --tap=scanoss/dist
```

Formula and cask updates must pin an upstream release URL and its exact SHA-256
digest. Keep the package inventory in this README synchronized with the files
in `Casks/` and `Formula/`.

Maintainers may apply the `pr-pull` label after review to run the repository's
bottle publication workflow. That workflow publishes to `main`; contributors
should not invoke it directly.
