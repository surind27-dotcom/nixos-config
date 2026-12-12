{pkgs, ...}: {
  programs.starship = {
    enable = true;
    settings = {
      add_newline = true;
      format = "[\\[](bold blue)$nix_shell$username$hostname[\\]](bold blue)$directory$git_branch$line_break$character";


      nix_shell = {
        disabled = false;
        heuristic = true;
        format = "[$symbol]($style)";
        symbol = "󱄅";
        style = "bold blue";
      };

      username = {
        show_always = true;
        format = "[$user]($style)";
        style_user = "bold blue";
        style_root = "bold red";
      };

      hostname = {
        ssh_only = false;
        format = "[@$hostname]($style)";
        style = "bold blue";
      };

      directory = {
        truncation_length = 3;
        truncate_to_repo = true;
        style = "bold blue";
      };

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
      };
    };
  };
}
