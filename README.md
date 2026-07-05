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
