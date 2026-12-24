# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."aerc/aerc.conf".text = ''
    [ui]
    styleset-name=gruvbox-material-hard
  '';
  xdg.configFile."aerc/stylesets/gruvbox-material-hard".text = ''
    *.default=true
    *.normal=true

    default.fg=#d4be98
    default.bg=#1d2021

    border.fg=#504945
    border.bg=#1d2021

    title.fg=#1d2021
    title.bg=#7daea3
    title.bold=true
    header.fg=#7daea3
    header.bold=true

    error.fg=#ea6962
    error.bold=true
    warning.fg=#d8a657
    success.fg=#a9b665

    statusline*.fg=#d4be98
    statusline*.bg=#32302f
    statusline_error.fg=#ea6962
    statusline_success.fg=#a9b665

    # Tabs
    tab.fg=#d4be98
    tab.bg=#1d2021
    tab.selected.fg=#1d2021
    tab.selected.bg=#7daea3
    tab.selected.bold=true

    # Message list
    msglist_default.fg=#d4be98
    msglist_unread.bold=true
    msglist_unread.fg=#ddc7a1
    msglist_read.fg=#a89984
    msglist_flagged.fg=#d8a657
    msglist_deleted.fg=#7c6f64
    msglist_marked.fg=#1d2021
    msglist_marked.bg=#d8a657
    msglist_answered.fg=#a9b665
    msglist_pill.bg=#45403d

    # Selected row: dark text on teal
    msglist*.selected.fg=#1d2021
    msglist*.selected.bg=#7daea3
    msglist*.selected.reverse=false

    # Folder list
    dirlist_default.fg=#d4be98
    dirlist_unread.fg=#d8a657
    dirlist_recent.fg=#a9b665
    dirlist*.selected.fg=#1d2021
    dirlist*.selected.bg=#7daea3
    dirlist*.selected.reverse=false

    # Completion / selectors
    completion_default.bg=#32302f
    completion_pill.bg=#7daea3
    selector_default.fg=#d4be98
    selector_chooser.bold=true
    selector_focused.fg=#1d2021
    selector_focused.bg=#7daea3

    # Message parts
    part_mimetype.fg=#7daea3
    part_filename.fg=#d8a657
  '';
}
