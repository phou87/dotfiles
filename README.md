# dotfiles

Shell and Git configuration for macOS and Linux.

## Install

```sh
git clone https://github.com/phou87/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

The script symlinks each file into your home directory. A file that is already
there is renamed to `<name>.backup.<timestamp>`. Copy anything you still need
from the backup into the matching `.local` file below, then open a new shell.

## Files

| File | Purpose |
| --- | --- |
| `.shellrc` | Settings shared by bash and zsh: Homebrew, editor, RVM, Git branch for the prompt |
| `.zshrc` | Zsh history, completion and prompt |
| `.bash_profile`, `.bashrc` | The same for bash |
| `.gitconfig` | Git defaults and aliases (Git 2.37 or newer) |

## Machine-specific settings

These files are loaded last if they exist, and are not tracked here:

- `~/.zshrc.local`
- `~/.bashrc.local`
- `~/.gitconfig.local`, for example to use a work email:

  ```ini
  [user]
      email = you@work.example
  ```
