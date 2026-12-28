# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."fastfetch/config.jsonc".text = ''
    {
        "display": {
            "size": {
                "maxPrefix": "MB",
                "ndigits": 0,
                "spaceBeforeUnit": "never"
            },
            "freq": {
                "ndigits": 3,
                "spaceBeforeUnit": "never"
            }
        },
        "modules": [
            "title",
            "separator",
            "os",
            "host",
            {
                "type": "board",
                "key": "Host",
                "condition": {
                    "succeeded": false
                }
            },
            {
                "type": "kernel",
                "format": "{release}"
            },
            "uptime",
            {
                "type": "packages",
                "combined": true
            },
            "shell",
            {
                "type": "display",
                "compactType": "original",
                "key": "Resolution"
            },
            {
                "type": "de",
                "key": "DE"
            },
            {
                "type": "wm",
                "key": "WM"
            },
            "wmtheme",
            "theme",
            "icons",
            "terminal",
            {
                "type": "terminalfont",
                "format": "{/name}{-}{/}{name}{?size} {size}{?}"
            },
            {
                "type": "cpu",
                "showPeCoreCount": false
            },
            {
                "type": "gpu",
                "key": "GPU",
                "format": "{name}"
            },
            {
                "type": "memory",
                "format": "{used} / {total}"
            },
            "break",
            "colors"
        ]
    }
  '';
}
