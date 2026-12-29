### .files

powered by [dotbot](https://github.com/anishathalye/dotbot)

clone and run `./install.sh`

### Homebrew

`./install.sh` runs `brew bundle`. Sign in to the Mac App Store before running it so the `mas` entries can be installed.

`OpenEmu` and `Island` are not managed by Homebrew: the `openemu` cask is disabled because it does not pass the Gatekeeper check, and there is no cask for `Island`. Install them manually.

On Apple Silicon, Steam is installed by `scripts/steam-arm64-mac.sh` (vendored from
[i1rr/steam-arm64-mac](https://github.com/i1rr/steam-arm64-mac), MIT), not by the `steam` cask:
the official installer still ships an Intel-only bootstrapper and requires Rosetta 2. The script
downloads the universal bootstrapper from Valve's CDN, verifies it, replaces
`/Applications/Steam.app`, and opts into the beta channel with the native client. `./install.sh`
skips it when Steam already has an arm64 slice; quit Steam and run
`./scripts/steam-arm64-mac.sh --force` to refresh the bootstrapper. If the old cask is still
installed, run `brew uninstall --cask steam` first so `brew upgrade` does not overwrite the native
app with the Intel stub.

The theme is TokyoNight: Night for dark appearance and Day for light where an app switches
automatically — `fish` (`[light]`/`[dark]` in `config/fish/themes/TokyoNight.theme`, selected with
`fish_config theme choose TokyoNight`), `bat` (`--theme="auto:system"`), `lazygit`
(`gui.theme`/`gui.lightTheme` and its `git.diffRenderers` delta command using `{{colorScheme}}`)
and `yazi` (`config/yazi/theme.toml` + `tokyonight-night`/`tokyonight-day` flavors).
`starship`, `sk`, `helix` and `git` diffs (delta) use the Night palette.

###### enabling touch id authorization for sudo
`sudo_local` survives macOS updates (Sonoma and later):
```bash
sudo sed -e 's/^#auth/auth/' /etc/pam.d/sudo_local.template | sudo tee /etc/pam.d/sudo_local
```

### macOS useful terminal commands and links

[Backup and Restore GPG key](https://www.jwillikers.com/backup-and-restore-a-gpg-key)

###### IntelliJ IDEA hides a path in the project tree

Help → Edit Custom Properties… → add the following
```
project.tree.structure.show.url=false
```

###### run "damaged" apps
```
sudo xattr -rd com.apple.quarantine /Applications/xxx.app
```

###### generate secure password and copy to clipboard
```
LC_ALL=C tr -dc "[:alnum:]" < /dev/urandom | head -c 20 | pbcopy
```
