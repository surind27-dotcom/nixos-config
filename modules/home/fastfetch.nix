{ pkgs, ... }:
let
  u = hex: builtins.fromJSON ''"\u${hex}"'';

  esc  = u "001b";
  gray = "${esc}[90m";

  iconLaptop   = u "F109";   # nf-fa-laptop
  iconChip     = u "F2DB";   # nf-fa-microchip
  iconGpu      = u "F26C";   # nf-fa-tv
  iconMemory   = u "F538";   # nf-fa-memory
  iconDisk     = u "F0A0";   # nf-fa-hdd
  iconNixos    = u "F313";   # nf-linux-nixos
  iconLinux    = u "F17C";   # nf-fa-linux
  iconBios     = u "F2DB";   # nf-fa-microchip
  iconPackage  = u "F0C4";   # nf-oct-package
  iconShell    = u "F120";   # nf-fa-terminal
  iconDe       = u "F108";   # nf-fa-desktop
  iconLm       = u "F26C";   # nf-fa-tv
  iconWm       = u "F2D0";   # nf-fa-window-maximize
  iconWmTheme  = u "F1FC";   # nf-fa-paint-brush
  iconTerminal = u "F120";   # nf-fa-terminal
in
{
  programs.fastfetch = {
    enable = true;
    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";

      logo = {
        type   = "builtin";
        source = "nixos";
        width  = 16;
        height = 10;
        padding = { top = 2; left = 1; };
        color = {
          "1" = "#9ccfd8"; "2" = "#9ccfd8"; "3" = "#9ccfd8";
          "4" = "#9ccfd8"; "5" = "#9ccfd8"; "6" = "#9ccfd8";
        };
      };

      modules = [
        "break"

        # ── Hardware ──────────────────────────────────────────
        { type = "custom"; format = "${gray}── Hardware ──"; }
        { type = "host";   key = "${iconLaptop} PC";    keyWidth = 12; keyColor = "green"; }
        
        # CPU и GPU очищены от скобок и частоты:
        { type = "cpu";    key = "${iconChip} CPU";     keyWidth = 12; keyColor = "green"; format = "{name}"; }
        { type = "gpu";    key = "${iconGpu} GPU";      keyWidth = 12; keyColor = "green"; format = "{name}"; }
        
        { type = "memory"; key = "${iconMemory} RAM";   keyWidth = 12; keyColor = "green"; }
        { type = "disk"; key = "${iconDisk} Disk"; keyWidth = 12; keyColor = "green"; 
  format = "{1} / {2} ({3})"; } # Оставит только "Занято / Всего (Процент)"

        "break"

        # ── Software ──────────────────────────────────────────
        { type = "custom"; format = "${gray}── Software ──"; }
        { type = "os";       key = "${iconNixos} OS";       keyWidth = 12; keyColor = "yellow"; }
        { type = "kernel";   key = "${iconLinux} Kernel";   keyWidth = 12; keyColor = "yellow"; }
#        { type = "bios";     key = "${iconBios} BIOS";      keyWidth = 12; keyColor = "yellow"; }
        { type = "packages"; key = "${iconPackage} Pkgs";   keyWidth = 12; keyColor = "yellow";
          disabled = [ "flatpak" "snap" ]; }
        { type = "shell";    key = "${iconShell} Shell";    keyWidth = 12; keyColor = "yellow"; }

        "break"

        # ── Desktop ───────────────────────────────────────────
        { type = "custom"; format = "${gray}── Desktop ──"; }
        { type = "de";       key = "${iconDe} DE";          keyWidth = 12; keyColor = "blue"; }
#        { type = "lm";       key = "${iconLm} LM";          keyWidth = 12; keyColor = "blue"; }
        { type = "wm";       key = "${iconWm} WM";          keyWidth = 12; keyColor = "blue"; }
        { type = "wmtheme";  key = "${iconWmTheme} Theme";  keyWidth = 12; keyColor = "blue"; }
        { type = "terminal"; key = "${iconTerminal} Term";  keyWidth = 12; keyColor = "blue"; }

        "break"

        # ── Uptime / Age / DT ─────────────────────────────────
        { type = "custom"; format = "${gray}── Uptime / Age ──"; }
        {
          type     = "command";
          key      = "› OS Age";
          keyWidth = 12;
          keyColor = "magenta";
          text     = "birth_install=$(stat -c %W /); current=$(date +%s); time_progression=$((current - birth_install)); days_difference=$((time_progression / 86400)); echo $days_difference days";
        }
        { type = "uptime";   key = "› Uptime";   keyWidth = 12; keyColor = "magenta"; }
        { type = "datetime"; key = "› DateTime"; keyWidth = 12; keyColor = "magenta"; }

        "break"

        { type = "colors"; paddingLeft = 2; symbol = "circle"; }
      ];
    };
  };
}	
