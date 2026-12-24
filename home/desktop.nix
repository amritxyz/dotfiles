{ config, ... }:
{
  xdg.enable = true;
  xdg.desktopEntries = {
    file = { name = "File Manager"; exec = "foot -e lf %u"; };
    img = { name = "Image viewer"; exec = "imv -W 1100 -H 575 %f"; };
    mail = { name = "Mail"; exec = "foot -e aerc %u"; };
    pdf = { name = "PDF reader"; exec = "zathura %u"; };
    text = { name = "Text editor"; exec = "foot -e nvim %u"; };
    torrent = { name = "Torrent"; exec = "qbittorrent %U"; };
    video = { name = "Video viewer"; exec = "mpv %f"; };
  };
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "application/javascript" = [ "text.desktop" ];
      "application/json" = [ "text.desktop" ];
      "application/ogg" = [ "video.desktop" ];
      "application/pdf" = [ "pdf.desktop" ];
      "application/postscript" = [ "pdf.desktop" ];
      "application/rss+xml" = [ "rss.desktop" ];
      "application/x-bittorrent" = [ "torrent.desktop" ];
      "application/x-cbr" = [ "pdf.desktop" ];
      "application/x-cbz" = [ "pdf.desktop" ];
      "application/x-comic+zip" = [ "pdf.desktop" ];
      "application/x-comic" = [ "pdf.desktop" ];
      "image/gif" = [ "img.desktop" ];
      "image/jpeg" = [ "img.desktop" ];
      "image/jpg" = [ "img.desktop" ];
      "image/png" = [ "img.desktop" ];
      "image/vnd.djvu" = [ "img.desktop" ];
      "inode/directory" = [ "file.desktop" ];
      "text/plain" = [ "text.desktop" ];
      "text/x-shellscript" = [ "text.desktop" ];
      "audio/mpeg" = [ "video.desktop" ];
      "video/mp4" = [ "video.desktop" ];
      "video/x-matroska" = [ "video.desktop" ];
      "x-scheme-handler/lbry" = [ "lbry.desktop" ];
      "x-scheme-handler/magnet" = [ "torrent.desktop" ];
      "x-scheme-handler/mailto" = [ "mail.desktop" ];
    };
  };
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    desktop = "${config.home.homeDirectory}";
    templates = "${config.home.homeDirectory}";
    documents = "${config.home.homeDirectory}/.local/dox";
    download = "${config.home.homeDirectory}/.local/dl";
    music = "${config.home.homeDirectory}/.local/music";
    pictures = "${config.home.homeDirectory}/.local/img";
    publicShare = "${config.home.homeDirectory}/.local/pub";
    videos = "${config.home.homeDirectory}/.local/vids";
    projects = "${config.home.homeDirectory}/.local/dev";
  };
  xdg.configFile."fontconfig/conf.d/99-user.conf".text = ''
    <?xml version="1.0"?>
    <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
    <fontconfig>

    	<!-- Rendering -->
    	<match target="font">
    		<edit name="antialias" mode="assign"><bool>true</bool></edit>
    		<edit name="hinting" mode="assign"><bool>true</bool></edit>
    		<edit name="hintstyle" mode="assign"><const>hintslight</const></edit>
    		<edit name="rgba" mode="assign"><const>rgb</const></edit>
    		<edit name="lcdfilter" mode="assign"><const>lcddefault</const></edit>
    		<edit name="embeddedbitmap" mode="assign"><bool>false</bool></edit>
    	</match>

    	<!-- Colour emoji are bitmaps, so keep them enabled for this font -->
    	<match target="font">
    		<test name="family"><string>Noto Color Emoji</string></test>
    		<edit name="embeddedbitmap" mode="assign"><bool>true</bool></edit>
    	</match>

    	<!-- Metric-compatible families -->

    	<!-- Arial / Helvetica -> Liberation Sans -->
    	<alias binding="same">
    		<family>Arial</family>
    		<prefer>
    			<family>Liberation Sans</family>
    		</prefer>
    	</alias>
    	<alias binding="same">
    		<family>Helvetica</family>
    		<prefer>
    			<family>Liberation Sans</family>
    		</prefer>
    	</alias>

    	<!-- Arial Narrow -> TeX Gyre Heros Cn -->
    	<alias binding="same">
    		<family>Arial Narrow</family>
    		<prefer>
    			<family>TeX Gyre Heros Cn</family>
    		</prefer>
    	</alias>

    	<!-- Times New Roman -> Liberation Serif -->
    	<alias binding="same">
    		<family>Times New Roman</family>
    		<prefer>
    			<family>Liberation Serif</family>
    		</prefer>
    	</alias>

    	<!-- Courier New -> Liberation Mono -->
    	<alias binding="same">
    		<family>Courier New</family>
    		<prefer>
    			<family>Liberation Mono</family>
    		</prefer>
    	</alias>

    	<!-- Calibri -> Carlito, Cambria -> Caladea -->
    	<alias binding="same">
    		<family>Calibri</family>
    		<prefer>
    			<family>Carlito</family>
    		</prefer>
    	</alias>
    	<alias binding="same">
    		<family>Cambria</family>
    		<prefer>
    			<family>Caladea</family>
    		</prefer>
    	</alias>

    	<!-- Georgia -> Noto Serif (no official-repo) -->
    	<alias binding="same">
    		<family>Georgia</family>
    		<prefer>
    			<family>Noto Serif</family>
    		</prefer>
    	</alias>

    	<!-- Defaults -->
    	<alias>
    		<family>monospace</family>
    		<prefer>
    			<family>Hack</family>
    			<family>Noto Color Emoji</family>
    		</prefer>
    	</alias>
    	<alias>
    		<family>sans-serif</family>
    		<prefer>
    			<family>Inter</family>
    			<family>Noto Color Emoji</family>
    		</prefer>
    	</alias>
    	<alias>
    		<family>serif</family>
    		<prefer>
    			<family>Noto Serif</family>
    			<family>Noto Color Emoji</family>
    		</prefer>
    	</alias>

    </fontconfig>
  '';
}
