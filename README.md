### .files

powered by [dotbot](https://github.com/anishathalye/dotbot)

clone and run `./install.sh`

### Homebrew

`./install.sh` runs `brew bundle`. Sign in to the Mac App Store before running it so the `mas` entries can be installed.

`OpenEmu` and `Island` are not managed by Homebrew: the `openemu` cask is disabled because it does not pass the Gatekeeper check, and there is no cask for `Island`. Install them manually.

The theme is set in `config/fish/config.fish` with `fish_config theme choose TokyoNight`; the
`config/fish/themes/TokyoNight.theme` file switches between TokyoNight Day and Moon following the
terminal's light/dark background. The same choice drives `sk` and `starship` colors.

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
