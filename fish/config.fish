if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -gx EDITOR nvim

if test -f ~/.config/fish/local.fish
    source ~/.config/fish/local.fish
end

fish_add_path -g /opt/homebrew/opt/libpq/bin

~/.local/bin/mise activate fish | source

# pnpm
set -gx PNPM_HOME '/Users/tf63/.pnpm'
if not string match -q -- "$PNPM_HOME/bin" $PATH
    set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end
