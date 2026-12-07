<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>

	<!--
		User font configuration

		All fonts below are in the official Arch repositories:
		  ttf-hack, ttf-hack-nerd, inter-font, noto-fonts,
		  noto-fonts-emoji, ttf-liberation, ttf-carlito, ttf-caladea,
		  ttf-dejavu

		Optional, official repo:
		  noto-fonts-cjk             -> CJK pages in the browser
		  ttf-roboto                 -> exact Roboto for sites that request it
		  ttf-croscore               -> Arimo / Tinos / Cousine metric clones
	-->

	<!--
	     Rendering: smooth, not harsh

	     hintslight keeps stems crisp without the "chunky" look of full
	     hinting.  embeddedbitmap=false makes FreeType use the smooth
	     vector outlines instead of hard embedded bitmaps at small sizes.
	-->
	<match target="font">
		<edit name="antialias" mode="assign"><bool>true</bool></edit>
		<edit name="hinting" mode="assign"><bool>true</bool></edit>
		<edit name="hintstyle" mode="assign"><const>hintslight</const></edit>
		<edit name="autohint" mode="assign"><bool>false</bool></edit>
		<edit name="rgba" mode="assign"><const>rgb</const></edit>
		<edit name="lcdfilter" mode="assign"><const>lcddefault</const></edit>
		<edit name="embeddedbitmap" mode="assign"><bool>false</bool></edit>
	</match>

	<!-- Colour emoji are bitmap-only; they must keep their strikes. -->
	<match target="font">
		<test name="family"><string>Noto Color Emoji</string></test>
		<edit name="embeddedbitmap" mode="assign"><bool>true</bool></edit>
	</match>

	<!-- Emoji fallback for every family -->
	<match target="pattern">
		<edit name="family" mode="append" binding="weak">
			<string>Noto Color Emoji</string>
		</edit>
	</match>

	<!-- Defaults -->
	<alias>
		<family>monospace</family>
		<prefer>
			<family>Hack</family>
			<family>DejaVu Sans Mono</family>
			<family>Noto Sans Mono</family>
			<family>Noto Color Emoji</family>
		</prefer>
	</alias>

	<alias>
		<family>sans-serif</family>
		<prefer>
			<family>Inter</family>
			<family>Noto Sans</family>
			<family>DejaVu Sans</family>
			<family>Noto Color Emoji</family>
		</prefer>
	</alias>

	<alias>
		<family>serif</family>
		<prefer>
			<family>Noto Serif</family>
			<family>DejaVu Serif</family>
			<family>Liberation Serif</family>
			<family>Noto Color Emoji</family>
		</prefer>
	</alias>

	<alias>
		<family>system-ui</family>
		<prefer>
			<family>Inter</family>
			<family>Noto Sans</family>
			<family>DejaVu Sans</family>
		</prefer>
	</alias>

	<!--
	     Metric-compatible web aliases

	     binding="weak" means: only substitute when the requested font
	     is not actually installed.  So if you ever install the real
	     Microsoft/Apple font, it wins and this file stays out of the way.
	-->

	<!-- Arial / Helvetica family -->
	<alias binding="weak">
		<family>Arial</family>
		<prefer><family>Liberation Sans</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Helvetica</family>
		<prefer><family>Liberation Sans</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Helvetica Neue</family>
		<prefer><family>Liberation Sans</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Arial Narrow</family>
		<prefer><family>Nimbus Sans Narrow</family></prefer>
	</alias>

	<!-- Times family -->
	<alias binding="weak">
		<family>Times New Roman</family>
		<prefer><family>Liberation Serif</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Times</family>
		<prefer><family>Liberation Serif</family></prefer>
	</alias>

	<!-- Courier family -->
	<alias binding="weak">
		<family>Courier New</family>
		<prefer><family>Liberation Mono</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Courier</family>
		<prefer><family>Liberation Mono</family></prefer>
	</alias>

	<!-- Microsoft Office / Windows fonts -->
	<alias binding="weak">
		<family>Calibri</family>
		<prefer><family>Carlito</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Cambria</family>
		<prefer><family>Caladea</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Verdana</family>
		<prefer><family>DejaVu Sans</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Tahoma</family>
		<prefer><family>DejaVu Sans</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Segoe UI</family>
		<prefer><family>Inter</family><family>Noto Sans</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Segoe UI Variable</family>
		<prefer><family>Inter</family><family>Noto Sans</family></prefer>
	</alias>

	<!-- Georgia: no official metric clone. -->
	<alias binding="weak">
		<family>Georgia</family>
		<prefer><family>Noto Serif</family><family>DejaVu Serif</family></prefer>
	</alias>

	<!-- Common CSS / macOS / Android stacks -->
	<alias binding="weak">
		<family>-apple-system</family>
		<prefer><family>Inter</family></prefer>
	</alias>
	<alias binding="weak">
		<family>BlinkMacSystemFont</family>
		<prefer><family>Inter</family></prefer>
	</alias>
	<alias binding="weak">
		<family>SF Pro Text</family>
		<prefer><family>Inter</family></prefer>
	</alias>
	<alias binding="weak">
		<family>SF Pro Display</family>
		<prefer><family>Inter</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Roboto</family>
		<prefer><family>Inter</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Droid Sans</family>
		<prefer><family>Noto Sans</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Fira Sans</family>
		<prefer><family>Inter</family></prefer>
	</alias>
	<alias binding="weak">
		<family>Cantarell</family>
		<prefer><family>Inter</family><family>Noto Sans</family></prefer>
	</alias>

</fontconfig>
