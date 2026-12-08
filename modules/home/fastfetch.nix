{ pkgs, ... }:
{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        type = "builtin";   # <-- Указываем, что логотип встроенный
        source = "nixos";   # <-- Имя логотипа теперь здесь
        color = {
          "1" = "#9ccfd8";
          "2" = "#9ccfd8";
          "3" = "#9ccfd8";
          "4" = "#9ccfd8";
          "5" = "#9ccfd8";
          "6" = "#9ccfd8";
        };
      };

      modules = [
        "title"
        "separator"
        "os"
        "kernel"
        "uptime"
        "packages"
        "shell"
        "de"
        "wm"
        "terminal"
        "cpu"
        "gpu"
        "memory"
        "break"
        "colors"
      ];
    };
  };
}
