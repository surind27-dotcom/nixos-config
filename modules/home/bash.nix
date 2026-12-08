{pkgs,...}:
{
  programs.bash = {
    enable = true;
    enableCompletion = true;
    initExtra = ''
      NIXOS_ICON=$'\uf313'
      PS1="\[\e[34m\][ ''${NIXOS_ICON} \u@\h ]\$ \[\e[0m\]"
    '';
  };
}
