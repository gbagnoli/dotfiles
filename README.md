# Dotfiles

install brew first

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

then run `./install.sh`

## SSH agent

The Brew profiles install Keychain 3. Interactive Bash logins and new Bash
terminals use it to load standard OpenSSH identity files such as
`~/.ssh/id_ed25519` into a shared SSH agent. Enter each protected key's
passphrase when prompted. The agent keeps the unlocked key in memory until the
agent stops or the key is removed. Check the loaded keys with `ssh-add -l`.

To select which keys load on a machine, set `DOTFILES_SSH_KEYS` in
`~/.bashrc.local`.

```bash
DOTFILES_SSH_KEYS=("$HOME/.ssh/id_ed25519_work" "$HOME/.ssh/id_ed25519_personal")
```

## distrobox

If you want distrobox, then run `distrobox assmemble create ./distrobox.ini`

## development

Please install the git hooks

```
ln -s $(pwd)/hooks/pre-commit.sh .git/hooks/pre-commit
ln -s $(pwd)/hooks/pre-push.sh .git/hooks/pre-push
```

### Automatic updates on systemd

Running `install.sh` installs a daily user timer. The updater fast-forwards the
tracked Git branch and reruns the installer with `-V` when the installed commit
changes. A dirty checkout is skipped, and failed installs are retried on the
next run. The installed commit is tracked in local Git metadata.

Run immediately with `systemctl --user start dotfiles-update.service`. View
outcomes with `journalctl --user -u dotfiles-update.service`. On servers, enable
lingering for the account so updates continue while it is logged out.
