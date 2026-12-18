if cmd_exists bat
then
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
  export FORGIT_PAGER=bat

  function help() {
    "$@" --help 2>&1 | bat --plain --language=help
  }
#  unalias help

  # Cache des thèmes construit ici, à l'ouverture du shell, et pas par un script
  # chezmoi : le $HOME (cache et état de chezmoi compris) est partagé entre
  # l'hôte et ses distrobox, qui n'ont pas toutes bat, ni la même version.
  # Un cache par version, reconstruit quand un thème change.
  export BAT_CACHE_PATH="${XDG_CACHE_HOME:-$HOME/.cache}/bat/$(bat --version | cut -d' ' -f2)"
  [[ $BAT_CACHE_PATH/themes.bin -nt ${XDG_CONFIG_HOME:-$HOME/.config}/bat/themes ]] \
    || bat cache --build >/dev/null
  export BAT_THEME="Catppuccin Mocha"
fi
