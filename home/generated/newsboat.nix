# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."newsboat/config".text = ''
    #show-read-feeds no
    auto-reload no

    external-url-viewer "urlscan -dc -r 'linkhandler {}'"

    bind-key j down
    bind-key k up
    bind-key j next articlelist
    bind-key k prev articlelist
    bind-key J next-feed articlelist
    bind-key K prev-feed articlelist
    bind-key G end
    bind-key g home
    bind-key d pagedown
    bind-key u pageup
    bind-key l open
    bind-key h quit
    bind-key a toggle-article-read
    bind-key n next-unread
    bind-key N prev-unread
    bind-key D pb-download
    bind-key U show-urls
    bind-key x pb-delete

    browser "firefox --private-window %u &"
    macro , open-in-browser
    macro t set browser "qndl" ; open-in-browser ; set browser linkhandler
    macro a set browser "tsp yt-dlp --embed-metadata -xic -f bestaudio/best --restrict-filenames" ; open-in-browser ; set browser linkhandler
    macro v set browser "setsid -f mpv" ; open-in-browser ; set browser linkhandler
    macro w set browser "lynx" ; open-in-browser ; set browser linkhandler
    macro d set browser "dmenuhandler" ; open-in-browser ; set browser linkhandler
    macro c set browser "echo %u | xclip -r -sel c" ; open-in-browser ; set browser linkhandler
    macro C set browser "youtube-viewer --comments=%u" ; open-in-browser ; set browser linkhandler
    macro p set browser "peertubetorrent %u 480" ; open-in-browser ; set browser linkhandler
    macro P set browser "peertubetorrent %u 1080" ; open-in-browser ; set browser linkhandler

    # Main colors
    color background          default default
    color listnormal           default default
    color listfocus            yellow default bold
    color listnormal_unread    cyan default bold
    color listfocus_unread     red default bold

    # Deleted articles
    color listnormal_deleted   black default
    color listfocus_deleted    red default bold

    # Titles and status
    color title                yellow default bold
    color info                 default default

    # Hint bar
    color hint-key             cyan default bold
    color hint-keys-delimiter  black default
    color hint-separator       cyan default bold
    color hint-description     default default

    # Article
    color article              default default
    color end-of-text-marker   black default

    # Article highlights
    highlight all "---.*---" yellow default bold

    # Empty feeds
    highlight feedlist ".*(0/0))" black default

    # Metadata
    highlight article "(^Feed:.*|^Title:.*|^Author:.*)" cyan default bold
    highlight article "(^Date:.*)" black default
    highlight article "(^Link:.*)" cyan default
    highlight article "https?://[^ ]+" blue default underline

    # Article title
    highlight article "^(Title):.*$" yellow default bold

    # Special elements
    highlight article "\\[[0-9][0-9]*\\]" magenta default bold
    highlight article "\\[image\\ [0-9]+\\]" yellow default bold
    highlight article "\\[embedded flash: [0-9][0-9]*\\]" yellow default bold

    # Links and media
    highlight article ":.*\\(link\\)$" blue default
    highlight article ":.*\\(image\\)$" green default
    highlight article ":.*\\(embedded flash\\)$" magenta default
  '';
  xdg.configFile."newsboat/urls".text = ''
    https://amritxyz.github.io/index.xml
    https://lukesmith.xyz/index.xml
    https://christitus.com/index.xml
  '';
}
