{pkgs,...}:
{programs.starship = {
    enable = true;
    # При желании можно подмешать готовый пресет:
    # presets = [ "nerd-font-symbols" ];

    settings = {
      add_newline = false;
      format = "$directory$git_branch$git_status$nix_shell$cmd_duration$line_break$character";

      directory = {
        truncation_length = 3;
        truncate_to_repo = true;
        style = "bold blue";
      };

      git_branch = {
        symbol = " ";
        style = "bold purple";
      };

      git_status = {
        format = "([$all_status$ahead_behind]($style) )";
        style = "bold red";
      };

      nix_shell = {
        format = "via [$symbol$state]($style) ";
        symbol = " ";
        style = "bold cyan";
      };

      cmd_duration = {
        min_time = 2000;
        format = "took [$duration]($style) ";
        style = "bold yellow";
      };

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
      };
    };
  };
}
