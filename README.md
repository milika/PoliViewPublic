# Poli View

A portable viewer for pictures and videos in one window - built to be the fastest viewer on Windows that shows colours correctly. HDR pictures and videos are shown right. Nothing is installed: copy the folder anywhere (also a USB stick) and run `PoliView.exe` (64-bit Windows).

## Download

Newest version: https://github.com/milika/PoliViewPublic/releases

One line, no admin needed. In PowerShell (Windows 10/11):

    irm https://github.com/milika/PoliViewPublic/raw/main/install.ps1 | iex

It downloads the newest release from this repository, checks its SHA-256 against the one in the release, unpacks it into `%LOCALAPPDATA%\Programs\PoliView`, adds a "PoliView" Start Menu shortcut (the one Poli View itself makes when it associates file types - that step replaces it, never duplicates it) and starts Poli View. Run the same line again to update: your `PoliConfig.ini` and `logs\` stay. It needs no administrator rights and writes nothing to the registry. To remove Poli View, delete that folder and the shortcut (after associating file types, also undo them in Poli View first).

Another folder or no start afterwards: `$env:POLIVIEW_DIR = 'D:\Apps\PoliView'` and / or `$env:POLIVIEW_NO_START = '1'` (also `POLIVIEW_NO_SHORTCUT = '1'`) before the line. The script is [install.ps1](install.ps1) - read it before you run it.

In Windows 7/8.1, first switch TLS 1.2 on - once, as administrator (GitHub refuses the older protocols the old PowerShell uses):

    powershell -nop -c "reg add 'HKLM\SOFTWARE\Microsoft\.NETFramework\v2.0.50727' /v SchUseStrongCrypto /t REG_DWORD /d 1 /f;reg add 'HKLM\SOFTWARE\Microsoft\.NETFramework\v2.0.50727' /v SystemDefaultTlsVersions /t REG_DWORD /d 1 /f;reg add 'HKLM\SOFTWARE\Wow6432Node\Microsoft\.NETFramework\v2.0.50727' /v SchUseStrongCrypto /t REG_DWORD /d 1 /f;reg add 'HKLM\SOFTWARE\Wow6432Node\Microsoft\.NETFramework\v2.0.50727' /v SystemDefaultTlsVersions /t REG_DWORD /d 1 /f;reg add 'HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Client' /v Enabled /t REG_DWORD /d 1 /f;reg add 'HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Client' /v DisabledByDefault /t REG_DWORD /d 0 /f;reg add 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings\WinHttp' /v DefaultSecureProtocols /t REG_DWORD /d 0xA00 /f;reg add 'HKLM\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Internet Settings\WinHttp' /v DefaultSecureProtocols /t REG_DWORD /d 0xA00 /f"

(The last two keys are KB3140245: WinHTTP, which the program's own update check uses, has its own switch on Windows 7/8.1.)

Then, in a command prompt or PowerShell window (Windows 7 up to 11):

    powershell -nop -c "iex((New-Object Net.WebClient).DownloadString('https://github.com/milika/PoliViewPublic/raw/main/install.ps1'))"

Download Poli View only from this releases page. Unzip the folder anywhere and run `PoliView.exe`. Poli View checks once a day whether a newer version is on this page (menu: Information > Check For Updates Automatically; switch it off there); it sends only a request for a small version file, with a fixed program name and no identifier, and installs nothing by itself. Poli View can send a small crash report (the error, the end of the session log, your settings; never file names, folders or your user name) when it crashes or hangs, at the next start; menu: Settings > Send Crash Reports Automatically switches it off, and Information > Report A Problem... sends only what you type and tick, after showing it to you. Details, and everything else that uses the network: [privacy.md](privacy.md).

[Screenshots](screenshots/README.md) - pictures of the program, one line each.

## What it does

One window, one set of keys for pictures, video and sound. Pictures are decoded into linear-light floating-point RGB and everything on screen goes through OpenGL shaders, so scaling, HDR and the display calibration work on the light values, not on gamma-encoded pixels.

### Pictures
- **Formats:** JPEG (.jpg .jpeg .jpe .jfif), PNG, BMP, GIF (animated too), TIFF (.tif .tiff), ICO, WebP, AVIF, HEIC, JPEG 2000 (.jp2 .jpf), JPEG XL (.jxl), SVG (drawn sharp at any zoom, transparency kept), Netpbm (.pbm .pgm .ppm .pnm .pam, 8 and 16 bit), HDR .pfm and Poli View's own .hji. Camera RAW is not supported.
- **Fast browsing:** decoding runs in the background, the neighbours in the folder are prefetched, the natural order of file names (`img2` before `img10`), EXIF orientation applied. The first picture is on screen in about 0.3 seconds. A picture comes back with its zoom and the part that was in the window.
- **Zoom and move:** mouse wheel, `+` / `-`, fit (`*`), 100% / 50% (`1` / `2`), right-drag to pan, bicubic or pixel-art filtering (`F`), rotate (`R`), a pixel grid at high zoom.
- **Select, copy, crop:** drag a part of the picture to zoom into it, copy it (Ctrl+C) or crop it (Enter / `C`); draw, move, size and turn the rectangle with the mouse.
- **Text from pictures:** once you switch on Settings > Read Text In Pictures Automatically (it downloads its two models, 31 MB, once from huggingface.co), a picture with text is read in the background (on your PC, the pictures are never sent anywhere); `Ctrl+Shift+C` copies the words of the selected part, or of the whole picture, with their line breaks.
- **Colour picker:** a loupe with the pixels around the pointer, their `#RRGGBB`, R G B (and the linear light values); keys copy the colour. The title bar shows the cursor's coordinates and values.
- **Highlighter:** mark a picture like with a yellow marker (`M`); undo with Ctrl+Z.
- **Save:** Save As Image as PNG (16 bit), AVIF (lossless, high quality 10-bit, low quality 8-bit) or JPG; Crop And Save; Resize And Save (filtered in linear light, with a live preview and six filters). Saves run in the background and say what they did.
- **Print** with a preview: printer, paper, orientation, scale, colour / grayscale / black and white, resolution, margins, copies, and multi-page PDF selection (all pages, current page, or page range).
- **Whole-screen grab:** Ctrl+Shift+S saves the monitor under the window as an AVIF in Pictures\Poli View; an HDR monitor gives an HDR file.

### Video
- Whatever FFmpeg 8.1 plays (.mkv .mp4 .avi .mov .m4v .webm .wmv .flv .mpg .mpeg .ts .m2ts .mts .3gp .ogv and more), with chapters, audio-track and video-track choice, resume where you left off, the next video of the folder at the end (or stop / close, your choice), and Play / Pause / Stop in the taskbar thumbnail.
- **Seeking:** frame step, timed skips (2 / 5 / 10 s, adding up while you hold the key), key-frame jumps, chapters; seek-bar previews (a small picture and chapter title where you hover).
- **Speed and sound:** playback speed 0.25x-4x with the pitch kept, volume, audio delay trim for Bluetooth and soundbars, audio normalization, 2.0 / 5.1 output, loop between two marks (A-B), mirror and flip.
- **Cut:** mark a start and an end and save that piece in the video's own format, nothing re-encoded.
- **Snapshots:** a frame as AVIF (10-bit), HJI (keeps HDR), PNG or JPG; a contact sheet of 12 frames with their times; Save As Image, Resize And Save, Crop and Print also work on the frame on screen.
- The screen saver, display-off and sleep are held back while a video or sound plays. Turn on **Settings > Keep Screen On When Video Is Paused** to extend the hold to paused videos.
- **NVIDIA cards:** if the driver's power saving would make video stutter, Poli View can set *Prefer maximum performance* for itself: a checkbox in the dialog of the first start, later *Set NVIDIA To Maximum Performance* in Settings. It is written into the NVIDIA driver's own settings; to undo it: NVIDIA Control Panel > Manage 3D settings > Program Settings > Poli View > Power management mode.

### Sound
- MP3, M4A, M4B (audiobooks with chapters), AAC, FLAC, OGG, Opus, WAV, WMA, AIFF, MKA, AC3, APE, WV and more play in the same window with the same seek bar, speed and audio tracks. The window shows the cover picture when the file has one, otherwise the title, artist and album. Sounds keep their place in a list of their own.

### Subtitles
- External .srt .sub .txt .ass .ssa (drop one onto a playing video); embedded ASS / SSA drawn by libass as the author styled them (fonts, colours, positions, fades, fonts attached to an MKV); other embedded text in Poli View's own style; Blu-ray (PGS), DVD and DVB picture subtitles.
- Size, position and timing: smaller / larger, lower / higher, offset by half seconds; font, colours, outline, charset and preferred languages in Settings.
- **Subtitles from the internet:** the Subtitle menu lists what two free services (BSPlayer, OpenSubtitles; no account, no key) have for the playing video; picking one loads it and saves it next to the video for next time. What it sends is in [privacy.md](privacy.md); switch it off in Settings.
- **Translate subtitles** (Windows 10/11): Subtitle Track > Translate Subtitle... turns an English subtitle (a file, the one inside the video, or a picture subtitle read by the text reader) into another language **on your PC**; Translate As You Watch does it while the film plays, Translate Folder... for every video under a folder. The model is downloaded once (Opus-MT, 223 MB; optionally NLLB-200, 912 MB, non-commercial licence); the text is never sent anywhere.

### Jellyfin
- **Open Jellyfin** signs in to your own Jellyfin server (name and password or Quick Connect; Find servers looks on your network), and shows libraries, films, series and episodes with search, sorting and watched marks.
- A film or episode plays in Poli View: it starts where the server says you stopped (Shift+Enter from the beginning), your position is reported back, Next / Previous walk through a series, Tab lists the season, and the server's separate subtitle files are under Subtitle Track.
- **Send to Desktop:** right click a series, season, episode or film for a desktop shortcut that opens it. The large-text one shows just that season (or film): big rows, one click plays, the next episode follows by itself.
- **Jellyfin from the command line** (`--jellyfin ...`): sign in, search, open a library or series, play a film by name - see CommandLine.txt.
- **Settings...** in the Jellyfin window's toolbar limits what is asked for a slow connection or PC: bitrate (or measured automatically), resolution, HEVC / AV1 / 10-bit conversion, stereo sound.

### YouTube

Choose **Open YouTube** from the right-click menu. Type words and press Enter to search, or paste a video, playlist or channel link. Enter plays a video or opens a playlist; results show thumbnails and load more results. **Sign in...** on the toolbar adds your account's Home, Shorts and Subscriptions; the QR code includes the code while the link and spaced code are still shown. **Sign out** forgets the session. The toolbar shows only the applicable account button (Sign in... when signed out, Sign out when signed in).

While a video plays, PgDn / PgUp go to the next / previous video. In the YouTube window, Ctrl+U shows what is up next, Alt+C opens a channel, Alt+L switches between its Videos and Playlists, F5 repeats the search, and Esc goes back one level. Right-click a row for its actions.

You can use YouTube without an account, with no browser cookies; signing in is optional and keeps its session encrypted with Windows DPAPI. Live streams are unsupported. Picture quality depends on what YouTube offers, often 1080p or lower. YouTube is available outside legacy mode.

### PoliViewTV - for the TV

`PoliViewTV.exe`, in the same folder, is the player for a TV and the sofa: your folders, your Jellyfin server and YouTube as rows of large pictures, worked with a remote, a gamepad or the keyboard (OK / Enter opens and pauses, Back / Esc goes back, F2 is Settings, Alt+Enter is fullscreen, `--kiosk` stays fullscreen). The player screen has the next / previous videos, audio and subtitle choice and suggestions. It shares settings, history and the Jellyfin and YouTube sign-ins with Poli View and is updated with it. **Very old or slow PCs may not play 1080p in PoliViewTV.** What it sends: [privacy.md](privacy.md#poliviewtv).

### Colour and HDR
- A linear-light float pipeline; HDR pictures and video (PQ / HLG, BT.2020) are shown in HDR on an HDR screen and fitted to the screen otherwise.
- The monitor's colour profile is used (a wide-gamut screen is not oversaturated); pictures with their own profile (Display P3, Adobe RGB ...) are converted from it.
- Easy Display Calibration by eye; Image Display Adjustment (monitor luminance in nits, brightness, saturation, contrast, colour-blind compensation).
- A one-time check of how the graphics card shows colours.

### Windows and files
- **Portable:** nothing is installed; all settings are in `PoliConfig.ini` beside the program, nothing in the registry unless you ask for the optional file associations (the NVIDIA setting above, if you choose it, is kept by the graphics driver).
- One window each for pictures, videos and music: a file opened while Poli View runs goes to the open window of its kind (`/new` for another); several files dropped together make a playlist; the window opens where you left it; fullscreen with the transport bar at the bottom edge; always on top.
- **File associations** (optional, Settings): for images, videos and sounds, or only for the types nobody else opens; Explorer thumbnails and a preview pane for the types Windows cannot show (JPEG 2000, AVIF, HEIC, WebP, SVG, Netpbm ...); a viewer plugin for Total Commander (F3 and Quick View).
- Media Info for any file, including the versions of the decoders in use; Open File Location; Copy File Path.
- Updates: a check once a day (switch it off in the menu), nothing installed by itself.

## Windows 7 and 8.1

The same download runs there, in a lighter mode: video is drawn with Direct3D 9 and decoded by the graphics card when it can; pictures and music play as usual. Left out: PDF, JPEG XL and SVG; Save As Image, Crop, Resize and Print; the display calibration; picture subtitles such as DVD or Blu-ray ones (text subtitles are shown, without ASS styling) and subtitle translation; reading text in pictures; the line that moves with the sound. On an old, weak PC expect films up to about 720p. A secure (`https`) Jellyfin server may need a Microsoft update, and Poli View says which.

## Safe with files you don't trust

Poli View reads pictures, subtitles and videos that come from outside, so from version 2.0 the program itself is written in Rust, a memory-safe language. Decoders by others (FFmpeg, libheif, pdfium and more) are used unmodified and listed in [LICENCES.md](LICENCES.md).

## Licence

Free to use, for personal and commercial use. All rights reserved. Do not redistribute modified copies; download Poli View only from its official releases page. Third-party parts are under their own licences (see [LICENCES.md](LICENCES.md)).
