# dotfiles

Helen's Mac setup: shell, git, editor, terminal and Claude config, symlinked into place by `install.sh`.

## Gotchas
- `ai/CLAUDE.md` and `ai/settings.json` are Helen's global Claude Code instructions and settings (`~/.claude/`), loaded in every project. They are files to edit here, not instructions for working in this repo.
- Most files are symlinked into `~`, so an edit here changes the live config on Helen's Mac as soon as it's saved. LaunchAgents in `launchd/` are copied instead: they apply only after `./install.sh` runs again.
- `ai/skill-lock.json` is a copy of `~/.agents/.skill-lock.json`, written by `skills-add` and `skills-update` in `zsh/ai.zsh`. Change skills through those.
- API keys and machine-specific exports go in `~/.zshrc.local`, which `.zshrc` sources and the repo never sees.
- Some Macs this runs on (work Macs) have a different username. `install.sh` swaps `/Users/helen` for `$HOME` in the `launchd/` plists, but nothing rewrites `ai/settings.json` or other files, so write new paths there as `$HOME/…`. Hook commands in `ai/settings.json` run in a shell, so `$HOME` works there; the `dotfiles` marketplace `path` isn't run by a shell, so it still names `/Users/helen`.

## Conventions
- A new dotfile needs a `link` line in `install.sh` and a row in the README's Layout table. Then run `./install.sh --link` to link it.
- A new app or package goes by hand into the Brewfile for the Macs that need it: `Brewfile` (every Mac), `Brewfile.work` or `Brewfile.personal`. If Homebrew can't install it, add it to `Apps.md`.

## Ask first
Running `install.sh` with anything other than `--link`, `brew bundle`, `launchctl` or anything else that changes the Mac rather than the repo.
