# Writable copies (the app or a script rewrites these).
{ config, lib, pkgs, ... }:
let
  files = {
    "btop/btop.conf" = pkgs.writeText "seed" ''
    color_theme = "color"
    theme_background = false
    vim_keys = true
  '';
    "bleachbit/bleachbit.ini" = pkgs.writeText "seed" ''
    ﻿[bleachbit]
    auto_hide = True
    auto_detect_lang = True
    check_beta = False
    check_online_updates = False
    dark_mode = False
    debug = False
    delete_confirmation = True
    exit_done = False
    kde_shred_menu_option = False
    remember_geometry = True
    shred = False
    units_iec = False
    window_fullscreen = False
    window_maximized = False
    first_start = False
    version = 5.0.0
    window_x = 20
    window_y = 20
    window_width = 536
    window_height = 688

    [hashpath]

    [list/shred_drives]
    0 = ~/.cache
    1 = /tmp

    [preserve_languages]
    en = True

    [tree]
    bash = True
    bash.history = True
    bash.tmp = True
    firefox = True
    firefox.backup = True
    firefox.cache = True
    firefox.crash_reports = True
    firefox.dom = True
    firefox.forms = True
    firefox.session_restore = True
    firefox.site_preferences = True
    firefox.url_history = True
    firefox.vacuum = True
    journald = True
    journald.clean = True
    system = True
    system.cache = True
    system.clipboard = True
    system.custom = True
    system.desktop_entry = True
    system.recent_documents = True
    system.rotated_logs = True
    system.tmp = True
    system.trash = True
    libreoffice = True
    libreoffice.history = True
  '';
    "sqlitebrowser/sqlitebrowser.conf" = pkgs.writeText "seed" ''
    [%General]
    DBFileExtensions=SQLite database files (*.db *.sqlite *.sqlite3 *.db3)
    appStyle=0
    fontsize=12
    language=en_US
    maxRecentFiles=5
    promptsqltabsinnewproject=true
    recentFileList=@Invalid()
    toolbarStyle=2
    toolbarStyleBrowse=0
    toolbarStyleEditCell=0
    toolbarStyleSql=0
    toolbarStyleStructure=2

    [SQLLogDock]
    Log=Application

    [SchemaDock]
    dropEnquotedNames=true
    dropQualifiedNames=false
    dropSelectQuery=true

    [checkversion]
    enabled=true

    [databrowser]
    blob_text=BLOB
    complete_threshold=1000
    filter_delay=200
    filter_escape=\\
    font=monospace
    fontsize=12
    image_preview=false
    null_text=NULL
    symbol_limit=5000

    [db]
    defaultencoding=UTF-8
    defaultfieldtype=0
    defaultlocation=~/
    defaultsqltext=
    fontsize=12
    foreignkeys=true
    hideschemalinebreaks=true
    prefetchsize=50000
    savedefaultlocation=2

    [editor]
    auto_completion=true
    close_button_on_tabs=true
    error_indicators=true
    font=monospace
    fontsize=12
    horizontal_tiling=false
    identifier_quotes=0
    indentation_use_tabs=true
    splitter1_sizes=@Invalid()
    splitter2_sizes=@Invalid()
    tabsize=4
    upper_keywords=true
    wrap_lines=0

    [extensions]
    builtin=@Variant(\0\0\0\b\0\0\0\0)
    disableregex=false
    enable_load_extension=false
    list=@Invalid()

    [log]
    fontsize=12

    [proxy]
    authentication=false
    host=
    password=
    port=1
    type=system
    user=

    [remote]
    active=true
    client_certificates=@Invalid()
    clonedirectory=~/.local/share/sqlitebrowser/DB Browser for SQLite
  '';
    "mango/ani.conf" = pkgs.writeText "seed" ''
    source=./ani_no.conf
  '';
  };
in
{
  home.activation.seedApps = lib.hm.dag.entryAfter [ "writeBoundary" ] (
    lib.concatStrings (lib.mapAttrsToList (dest: src: ''
      [ -e "$HOME/.config/${dest}" ] || run install -Dm600 ${src} "$HOME/.config/${dest}"
    '') files));
}
