echo 25_path

## path
# Homebrew goes on this session's PATH, not the universal fish_user_paths, so nvm.fish stays ahead of it.
for brew in /opt/homebrew/bin/brew /usr/local/bin/brew
    if test -x $brew
        $brew shellenv fish | source
        break
    end
end
fish_add_path /usr/local/sbin
fish_add_path ~/bin
fish_add_path ~/sbin
fish_add_path ~/.cargo/bin
fish_add_path ~/.local/bin
fish_add_path ~/.radicle/bin
