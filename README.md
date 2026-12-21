# Dotfiles wizard

Work on progress.

# VPS

## Requirements:

- install `git` if not installed

```sh
apt update && apt install git && apt install ca-certificates
```

## Setup zsh with plugins on vps

Running latest on `main`:

```sh
rm -rf dotfiles-wizard && git clone --depth 1 https://github.com/TheMagicianDev/dotfiles-wizard.git && sh ./dotfiles-wizard/src/vps/install-dependencies.sh && sh ./dotfiles-wizard/src/vps/setup-shell
```

**For safety or avoiding breaking changes**. You can use the one liner bellow to clone at a specific branch, version, release tag (revision) and pin the version:

Set ref to a `tag` or a `branch`:

```sh
ref='v0.0.5' && rm -rf dotfiles-wizard && git clone --depth 1 --branch "$ref" [https://github.com/TheMagicianDev/dotfiles-wizard.git](https://github.com/TheMagicianDev/dotfiles-wizard.git) && sh ./dotfiles-wizard/src/vps/install-dependencies.sh && sh ./dotfiles-wizard/src/vps/setup-shell
```

And if you want to use **commit hash**, Then you can run this with ref='<Commit Hash>':

```sh
ref='2c675e2c6e3e22364fbbad4a9768106642b8028f' && rm -rf dotfiles-wizard && mkdir -p dotfiles-wizard && git -C dotfiles-wizard init -q && git -C dotfiles-wizard remote add origin [https://github.com/TheMagicianDev/dotfiles-wizard.git](https://github.com/TheMagicianDev/dotfiles-wizard.git) && git -C dotfiles-wizard fetch --depth 1 origin "$ref" && git -C dotfiles-wizard checkout -q FETCH_HEAD && sh ./dotfiles-wizard/src/vps/install-dependencies.sh && sh ./dotfiles-wizard/src/vps/setup-shell
```

# Macos

# Considerations and features

- Add files diffing and conflict resolution
  - in case they exists
  - just like git
    - need to be the exact same tool
    - so it gonna be supported by vscode
  - print files with conflicts
  - Add opening in vscode diffing for macos
