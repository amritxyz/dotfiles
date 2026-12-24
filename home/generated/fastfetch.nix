# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."fastfetch/config.jsonc".text = ''
    {
        "logo": {
            "color": {
                "1": "yellow",
                "2": "red"
            },
            "source": "arch_small",
            "padding": {
                "top": 1
            }
        },
        "display": {
            "separator": "  "
        },
        "modules": [
            "break",
            {
                "type": "title",
                "color": {
                    "user": "green",
                    "at": "black",
                    "host": "yellow"
                }
            },
            {
                "type": "os",
                "key": "os    ",
                "keyColor": "yellow"
            },
            {
                "type": "kernel",
                "key": "kernel",
                "keyColor": "yellow"
            },
            {
                "type": "host",
                "format": "{5} {1}",
                "key": "host  ",
                "keyColor": "yellow"
            },
            {
                "type": "packages",
                "key": "pkgs  ",
                "keyColor": "yellow"
            },
            {
                "type": "uptime",
                "format": "{2}h {3}m",
                "key": "uptime",
                "keyColor": "yellow"
            },
            {
                "type": "memory",
                "format": "{} / {}",
                "keyColor": "yellow"
            },
            "break"
        ]
    }
  '';
}
