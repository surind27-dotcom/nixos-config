{ pkgs, ... }:
{
  programs.clock-rs = {
    enable = true;
    settings = {
      general = {
        color = "#ebbcba"; # Rosé Pine Foam
        interval = 250;
        blink = true;
        bold = true;
      };

      position = {
        horizontal = "center";   # Прижаться к правому краю
        vertical = "center";     # Прижаться к нижнему краю
      };

      date = {
        fmt = "%d-%m-%Y";
        # hide_seconds = true; # Закомментируй, если хочешь видеть секунды
        use_12h = false;
        utc = false;
      };
    };
  };
}
