{pkgs, ...}: {
  programs.starship = {
    enable = true;
    settings = {
      add_newline = true;
      format = "$username$hostname$directory$cmd_duration$line_break$character";
    username = {
      show_always = true;
      format = "[nepupa](bold blue)";
      style_root = "fg:white bg:red";
    };

    hostname = {
      ssh_only = false;
      format = "[@$hostname](bold blue)[ ](fg:red)";
      style = "bold blue";
    };



      directory = {
        truncation_length = 3;
        truncate_to_repo = true;
        style = "bold blue";
        format = "[$path]($style) ";
      };

      cmd_duration = {
        min_time = 0;            # показывать всегда, даже 10 мс
        format = "took [$duration](fg:white) ";
      };

      character = {
        success_symbol = "[╰❯](bold green)";
        error_symbol = "[╰❯](bold red)";
      };
    };
  };
}
