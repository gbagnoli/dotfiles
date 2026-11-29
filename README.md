# Dotfiles

install brew first

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

then run `./install.sh`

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
