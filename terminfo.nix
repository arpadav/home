# --------------------------------------------------
# terminal descriptions for nix-built programs (tmux,
# helix, ...), whose ncurses never reads the distro's
# --------------------------------------------------
{ pkgs, ... }:
let
  # terminals the distro may not describe
  terminals = with pkgs; [
    ghostty
    kitty
  ];
in
{
  # --------------------------------------------------
  # recursive: ~/.terminfo stays a real directory, so `tic`
  # can add to it. forced: `kitten ssh` may have already
  # --------------------------------------------------
  home.file.".terminfo" = {
    source = "${pkgs.symlinkJoin {
      name = "terminfo";
      paths = map (t: t.terminfo) terminals;
    }}/share/terminfo";
    recursive = true;
    force = true;
  };
  home.sessionVariables.TERMINFO_DIRS =
    "\${TERMINFO_DIRS:+$TERMINFO_DIRS:}/etc/terminfo:/lib/terminfo:/usr/share/terminfo";
}
