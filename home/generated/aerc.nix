# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."aerc/aerc.conf".text = ''
    [ui]
    styleset-name=gruvbox-material-medium

    [filters]
    text/plain=colorize
    text/calendar=calendar
    message/delivery-status=colorize
    message/rfc822=colorize
    text/html=! html
    .headers=colorize
  '';
  xdg.configFile."aerc/stylesets/gruvbox-material-medium".text = ''
    *.default=true
    *.normal=true

    default.fg=#ebdbb2
    default.bg=#282828

    border.fg=#5a524c
    border.bg=#282828

    title.fg=#282828
    title.bg=#83a598
    title.bold=true
    header.fg=#83a598
    header.bold=true

    error.fg=#fb4934
    error.bold=true
    warning.fg=#fabd2f
    success.fg=#b8bb26

    statusline*.fg=#ebdbb2
    statusline*.bg=#3c3836
    statusline_error.fg=#fb4934
    statusline_success.fg=#b8bb26

    # Tabs
    tab.fg=#ebdbb2
    tab.bg=#282828
    tab.selected.fg=#282828
    tab.selected.bg=#83a598
    tab.selected.bold=true

    # Message list
    msglist_default.fg=#ebdbb2
    msglist_unread.bold=true
    msglist_unread.fg=#ebdbb2
    msglist_read.fg=#a89984
    msglist_flagged.fg=#fabd2f
    msglist_deleted.fg=#7c6f64
    msglist_marked.fg=#282828
    msglist_marked.bg=#fabd2f
    msglist_answered.fg=#b8bb26
    msglist_pill.bg=#45403d

    # Selected row: dark text on teal
    msglist*.selected.fg=#282828
    msglist*.selected.bg=#83a598
    msglist*.selected.reverse=false

    # Folder list
    dirlist_default.fg=#ebdbb2
    dirlist_unread.fg=#fabd2f
    dirlist_recent.fg=#b8bb26
    dirlist*.selected.fg=#282828
    dirlist*.selected.bg=#83a598
    dirlist*.selected.reverse=false

    # Completion / selectors
    completion_default.bg=#3c3836
    completion_pill.bg=#83a598
    selector_default.fg=#ebdbb2
    selector_chooser.bold=true
    selector_focused.fg=#282828
    selector_focused.bg=#83a598

    # Message parts
    part_mimetype.fg=#83a598
    part_filename.fg=#fabd2f
  '';
}
