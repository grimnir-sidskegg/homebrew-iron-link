# homebrew-iron-link

Homebrew tap for [iron-link](https://github.com/grimnir-sidskegg/iron-link)
(macOS, Apple Silicon).

```sh
brew tap grimnir-sidskegg/iron-link
brew trust grimnir-sidskegg/iron-link
brew install --cask iron-link
brew upgrade --cask iron-link
brew uninstall --cask iron-link          # keeps the config
brew uninstall --cask --zap iron-link    # also removes config and logs
```

Current Homebrew does not tap a third-party tap implicitly and refuses to
load a cask from it until the tap is trusted, hence the first two commands.

The cask installs the release `.pkg`: the app to `/Applications`, the daemon
to `/usr/local/bin` and a launchd LaunchDaemon that runs it as root for the
user who installed it. Install, upgrade and uninstall ask for the admin
password once. An upgrade restarts the daemon; a running app keeps the old
version until it is reopened.

The build is ad-hoc signed and not notarized. Homebrew quarantines only the
downloaded `.pkg`, so the installed app opens without a Gatekeeper prompt.

## Maintenance

After an iron-link release that carries the `.pkg`:

```sh
./bump.sh 0.3.3
git commit -am "iron-link 0.3.3"
git push
```
